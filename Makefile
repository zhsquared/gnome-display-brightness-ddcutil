all: pot update-po build

build: schemas
	mkdir -p "./dist"
	gnome-extensions pack \
		--force \
		--extra-source=ui \
		--extra-source=convenienceExt.js \
		--extra-source=conveniencePref.js \
		--extra-source=indicator.js \
		--extra-source=shortcut.js \
		./monitor-control@zhsquared.github.com/ \
		--out-dir=./dist

install:
	gnome-extensions install \
		--force \
		"./dist/monitor-control@zhsquared.github.com.shell-extension.zip"

pot:
	mkdir -p "./monitor-control@zhsquared.github.com/po"
	xgettext \
		--from-code=UTF-8 \
		--output="./monitor-control@zhsquared.github.com/po/monitor-control.pot" \
		"./monitor-control@zhsquared.github.com/ui/"* \
		"./monitor-control@zhsquared.github.com/extension.js" \
		"./monitor-control@zhsquared.github.com/shortcut.js"

update-po:
	for po_file in "./monitor-control@zhsquared.github.com/po/"*.po; do \
		msgmerge --update "$$po_file" "monitor-control@zhsquared.github.com/po/monitor-control.pot"; \
	done

schemas:
	glib-compile-schemas ./monitor-control@zhsquared.github.com/schemas

clean:
	rm -f "./dist/monitor-control@zhsquared.github.com.shell-extension.zip"
	rm -f "./monitor-control@zhsquared.github.com/schemas/gschemas.compiled"

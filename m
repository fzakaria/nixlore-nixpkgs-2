From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wiithon
Date: Wed, 05 Apr 2023 15:49:00 +0000
Message-ID: <120796.c1497718121@nixpkgs.nixlore.dev>
In-Reply-To: <120796@nixpkgs.nixlore.dev>
References: <120796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120796#issuecomment-1497718121
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick try at this, it relies on python2 which means `NIXPKGS_ALLOW_INSECURE` is needed, additionally it wants bazaar (now implemented by `breezy`). Having provided these I got as far as this

```
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/0hx32wk55ml88jrb1qxwg5c5yazfm6gf-bash-5.2-p15/bin/bash
failed to open trace file: [Errno 13] Permission denied: '/homeless-shelter'
brz: ERROR: Not a branch: "/build/source/".
*** GETTEXT *** Extract strings from code
xgettext --language=Python --no-wrap --sort-by-file --keyword=_ --keyword=N_ --from-code=utf-8 --package-name="wiithon" --package-version="0.95" --msgid-bugs-address="makiolo@gmail.com" -o po/plantilla.pot recursos/glade/wiithon.ui.h animar.py builder_wrapper.py cli.py config.py conversor.py core.py estadistica.py extraer.py fila_treeview.py gui.py informacion_gui.py loading.py pool.py preferencias.py selector_ficheros.py test.py textview_custom.py trabajo.py util.py wiitdb_schema.py wiitdb_xml.py wiithon.py 2> /dev/null
make: *** [Makefile:453: po/plantilla.pot] Error 127
```

I assume `gettext` is the next step here but I'm backing out as I think the dolphin project has come a long way towards solving the same issues. Good luck.

From: "singlethink" <singlethink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure gnome2.gtksourceview to build with autoconf 2.69
Date: Sun, 14 Mar 2021 22:02:54 +0000
Message-ID: <116336.c798988159@nixpkgs.nixlore.dev>
In-Reply-To: <116336@nixpkgs.nixlore.dev>
References: <116336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116336#issuecomment-798988159
X-GitHub-Login: singlethink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I tried  building with autoconf 2.70 by adding gtk-doc as a parameter of gtksourceview/default.nix (similar to desktops/gnome-2/platform/gtkglext/default.nix) and, while it can find `gtkdocize`, the builder fails later on with an unspecified error:
```
autoreconf: running: /nix/store/hm8xfxprfk4l1msb9hpjwgydilbqlvl5-autoconf-2.70/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:22: installing './compile'
configure.ac:16: installing './missing'
gtksourceview/Makefile.am:7: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
gtksourceview/Makefile.am: installing './depcomp'
gtksourceview/completion-providers/words/Makefile.am:1: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
parallel-tests: installing './test-driver'
tests/Makefile.am:1: warning: 'INCLUDES' is the old name for 'AM_CPPFLAGS' (or '*_CPPFLAGS')
autoreconf: './config.sub' is updated
autoreconf: './config.guess' is updated
autoreconf: Leaving directory '.'
builder for '/nix/store/kyqc0dmcc7l4q6agclw1i723lb5mf1dm-gtksourceview-2.10.5.drv' failed with exit code 1
error: build of '/nix/store/kyqc0dmcc7l4q6agclw1i723lb5mf1dm-gtksourceview-2.10.5.drv' failed
```

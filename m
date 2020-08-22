From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: peek: fails to build on macOS
Date: Sat, 22 Aug 2020 02:32:43 +0000
Message-ID: <95946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95946
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
peek fails to build on macOS

**To Reproduce**
Clone `nixpkgs` then `nix-build -A peek`

**Notify maintainers**
@puffnfresh @worldofpeace

**Log**
```
keybinder-3.0 v0.3.2

Prefix............... : /nix/store/8zd2sdjmbpw9c9rsk88g1nxjvjbhw0w9-keybinder3-0.3.2
GTK version ......... : gtk+-3.0
libkeybinder ........ : yes
gobject-introspection : yes
gtk-doc ............. : no

Now type make to compile
Then su to root and type: make install

building
build flags: SHELL=/nix/store/saggdc3mgg1h6fs05r9rv5isypqwzby8-bash-4.4-p23/bin/bash
Making all in libkeybinder
make[1]: Entering directory '/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-keybinder3-0.3.2.drv-0/source/libkeybinder'
  CC     bind.lo
bind.c:30:10: fatal error: 'gdk/gdkx.h' file not found
#include <gdk/gdkx.h>
         ^~~~~~~~~~~~
1 error generated.
make[1]: *** [Makefile:424: bind.lo] Error 1
make[1]: Leaving directory '/private/var/folders/s1/sm71lqk553d1_f8drd3tz_5r0000gn/T/nix-build-keybinder3-0.3.2.drv-0/source/libkeybinder'
make: *** [Makefile:359: all-recursive] Error 1
builder for '/nix/store/kpd2gm2yfk840b18yi9yfxhd66klpbc2-keybinder3-0.3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/vz8jh6pj5h6sd9w2s19s85ignk10y5ba-peek-1.5.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vz8jh6pj5h6sd9w2s19s85ignk10y5ba-peek-1.5.1.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95946

From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glib: build failure on darwin (staging)
Date: Tue, 02 Aug 2022 11:06:43 +0000
Message-ID: <184793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184793
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/staging#glib`

### Build log

I have the following error on my machine:
```
Building documentation for gobject
ERROR: Error in gtkdoc helper script:

ERROR: ['/nix/store/2n4m4682z0kvcrxj3zb8aamrsv9gbrdx-gtk-doc-1.33.2/bin/gtkdoc-scangobj', '--types=/private/tmp/nix-build-glib-2.72.3.d
rv-0/glib-2.72.3/build/docs/reference/gobject/gobject.types', '--module=gobject', '--run=', '--cflags=-I/private/tmp/nix-build-glib-2.7
2.3.drv-0/glib-2.72.3/gobject -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/gobject -I/nix/store/qg09jdcli466vi40g6ciq9z6vjsd816l-libffi-3.4.2-dev/include -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/. -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/. -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/glib -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/glib -I/nix/store/pp5cc4aavwnb8nqrqlrmb4y0fdsjyibp-pcre-8.45-dev/include -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/docs/reference/gobject/. -I/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/docs/reference/gobject/. -D_GNU_SOURCE -fno-strict-aliasing -DG_ENABLE_DEBUG -Wimplicit-fallthrough -Wmisleading-indentation -Wunused -Wno-unused-parameter -Wno-pedantic -Wno-format-zero-length -Wno-variadic-macros -Werror=format=2 -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Wstrict-prototypes -Wno-bad-function-cast -Werror=declaration-after-statement -Werror=implicit-function-declaration -Werror=missing-prototypes', '--ldflags=-L/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/gobject -Wl,-rpath,/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/gobject -L/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/glib -Wl,-rpath,/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/glib -lgobject-2.0 -lglib-2.0 -L/nix/store/475d0m4ya1x7ma9j4k8krpkzw0w09fvz-libffi-3.4.2/lib -lffi -L/nix/store/0k0ff0y0ym1cvgrv2ik3ab7cnhyxzr2y-pcre-8.45/lib -lpcre -framework Foundation -framework CoreFoundation -framework AppKit -framework Carbon -lm', '--cc=clang', '--ld=clang', '--output-dir=/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/build/docs/reference/gobject'] failed with status 1
In file included from gobject-scan.c:6:
/private/tmp/nix-build-glib-2.72.3.drv-0/glib-2.72.3/glib/glib-object.h:26:10: fatal error: 'gobject/glib-enumtypes.h' file not found
#include <gobject/glib-enumtypes.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
Meanwhile, #184329 reported another [error](https://logs.nix.ci/?key=nixos/nixpkgs.184329&attempt_id=aeaad656-c2e3-4819-aba8-fe1442d6cb5f).

### Additional context

### Notify maintainers

@lovek323 @raskin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184793

From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Sat, 19 Mar 2022 03:16:02 +0000
Message-ID: <160343.c1072927930@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1072927930
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build glib

<del>
Looks like glib still fails to build on darwin :thinking:
```
Building documentation for gobject
ERROR: Error in gtkdoc helper script:

ERROR: ['/nix/store/r5p3zydg65kvmwxagpn9bhhbbfr3bqh6-gtk-doc-1.33.2/bin/gtkdoc-scangobj', '--types=/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/docs/reference/gobject/gobject.types', '--module=gobject', '--run=', '--cflags=-I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/gobject -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/gobject -I/nix/store/bk8z644m3bmrx58559f8wq5wlsp68c76-libffi-3.4.2-dev/include -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/. -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/. -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/glib -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/glib -I/nix/store/ik48fyv6bqsmb8jw3hdvabn6zlcnkdb8-pcre-8.45-dev/include -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/docs/reference/gobject/. -I/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/docs/reference/gobject/. -D_GNU_SOURCE -fno-strict-aliasing -DG_ENABLE_DEBUG -Wimplicit-fallthrough -Wmisleading-indentation -Wunused -Wno-unused-parameter -Wno-pedantic -Wno-format-zero-length -Wno-variadic-macros -Werror=format=2 -Werror=init-self -Werror=missing-include-dirs -Werror=pointer-arith -Wstrict-prototypes -Wno-bad-function-cast -Werror=declaration-after-statement -Werror=implicit-function-declaration -Werror=missing-prototypes', '--ldflags=-L/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/gobject -Wl,-rpath,/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/gobject -L/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/glib -Wl,-rpath,/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/glib -lgobject-2.0 -lglib-2.0 -L/nix/store/2wkqmrns0yxy7g0g4xs1amblmfnz9lyg-libffi-3.4.2/lib -lffi -L/nix/store/xygi378s3cw52245ab6kcxrgay0fslyj-pcre-8.45/lib -lpcre -lm -framework Foundation CoreFoundation AppKit Carbon', '--cc=clang', '--ld=clang', '--output-dir=/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/docs/reference/gobject'] failed with status 1
clang-11: error: no such file or directory: 'CoreFoundation'
clang-11: error: no such file or directory: 'AppKit'
clang-11: error: no such file or directory: 'Carbon'
2022-03-19 03:01:04,430:scangobj.py:execute_command:1289:WARNING:Linking scanner failed: 1, command: clang gobject-scan.o -L/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/gobject -Wl,-rpath,/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/gobject -L/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/glib -Wl,-rpath,/private/tmp/nix-build-glib-2.72.0.drv-0/glib-2.72.0/build/glib -lgobject-2.0 -lglib-2.0 -L/nix/store/2wkqmrns0yxy7g0g4xs1amblmfnz9lyg-libffi-3.4.2/lib -lffi -L/nix/store/xygi378s3cw52245ab6kcxrgay0fslyj-pcre-8.45/lib -lpcre -lm -framework Foundation CoreFoundation AppKit Carbon -o gobject-scan

ninja: build stopped: subcommand failed.
error: builder for '/nix/store/2y3055gyh5v247na5qdgvmqzii6my2cn-glib-2.72.0.drv' failed with exit code 1;
```
</del>

---

(This is a random edit to re-trigger the glib.aarch64-darwin ofborg build on https://github.com/NixOS/nixpkgs/pull/160343/commits/0e78d578e643f353d6db74a8514bab28099760dc, the previous failure is https://logs.nix.ci/?key=nixos/nixpkgs.160343&attempt_id=8443d7a5-1925-4050-8813-0af12989ad70)

---

(Hmmm the build looks flaky... this time it builds on aarch64-darwin but fails on x86_64-darwin, with the same failure https://logs.nix.ci/?key=nixos/nixpkgs.160343&attempt_id=61e15302-366f-4887-89ef-3f60c7da68e7)

---

(All builds this time :see_no_evil: )

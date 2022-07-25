From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower, power-profiles-daemon: Fix GI_TYPELIB_PATH for tests
Date: Mon, 25 Jul 2022 18:35:58 +0000
Message-ID: <182687.c1194461585@nixpkgs.nixlore.dev>
In-Reply-To: <182687@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687#issuecomment-1194461585
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cross-compilation for upower since umockdev doesn't cross-compile properly.

```
Installing /build/umockdev-0.17.13/src/umockdev-wrapper to /nix/store/1qblp8rylkg0a0y6jlfv8b2m8innkl9d-umockdev-aarch64-unknown-linux-gnu-0.17.13-bin/bin
Running custom install script '/nix/store/v35hli0b3na323sjh7q5057pxmqw2v5x-meson-0.61.2/bin/meson --internal gtkdoc --sourcedir=/build/umockdev-0.17.13 --builddir=/build/umockdev-0.17.13/build --subdir=docs/reference --headerdirs=/build/umockdev-0.17.13/build --mainfile=umockdev-docs.xml --modulename=umockdev --moduleversion= --mode=auto --gtkdoc-scan=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-scan --gtkdoc-scangobj=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-scangobj --gtkdoc-mkdb=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-mkdb --gtkdoc-mkhtml=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-mkhtml --gtkdoc-fixxref=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-fixxref --htmlargs= --scanargs=--ignore-decorators@@VALA_EXTERN --scanobjsargs= --gobjects-types-file=/build/umockdev-0.17.13/docs/reference/umockdev.types --fixxrefargs= --mkdbargs= --html-assets= --content-files=/build/umockdev-0.17.13/build/docs/reference/version.xml --expand-content-files= --ignore-headers=uevent_sender.h@@ioctl_tree.h@@debug.h --installdir= --cc=aarch64-unknown-linux-gnu-gcc --ld=aarch64-unknown-linux-gnu-gcc --cflags=-I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/gio-unix-2.0 -I/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/include -Werror=missing-prototypes -Werror=strict-prototypes -Werror=nested-externs -Werror=pointer-arith -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=format-security -Werror=format=2 -Werror=unused-variable -Werror=return-type -Werror=uninitialized -Wcast-align -Wno-error=pragmas --ldflags=-L/build/umockdev-0.17.13/build/ -Wl,-rpath,/build/umockdev-0.17.13/build/ -lumockdev -L/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib -lglib-2.0 -lgobject-2.0 -lgio-2.0 -ludev -lutil -L/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/lib -lpcap'
--- stdout ---
Building documentation for umockdev
ERROR: Error in gtkdoc helper script:

ERROR: ['/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-scangobj', '--types=/build/umockdev-0.17.13/docs/reference/umockdev.types', '--module=umockdev', '--run=', '--cflags=-I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/gio-unix-2.0 -I/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/include -Werror=missing-prototypes -Werror=strict-prototypes -Werror=nested-externs -Werror=pointer-arith -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=format-security -Werror=format=2 -Werror=unused-variable -Werror=return-type -Werror=uninitialized -Wcast-align -Wno-error=pragmas', '--ldflags=-L/build/umockdev-0.17.13/build/ -Wl,-rpath,/build/umockdev-0.17.13/build/ -lumockdev -L/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib -lglib-2.0 -lgobject-2.0 -lgio-2.0 -ludev -lutil -L/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/lib -lpcap', '--cc=aarch64-unknown-linux-gnu-gcc', '--ld=aarch64-unknown-linux-gnu-gcc', '--output-dir=/build/umockdev-0.17.13/build/docs/reference'] failed with status 1
2022-07-24 22:29:19,374:scangobj.py:execute_command:1293:WARNING:Running scanner failed: [Errno 8] Exec format error: './umockdev-scan', command: ./umockdev-scan


--- stderr ---

FAILED: install script '/nix/store/v35hli0b3na323sjh7q5057pxmqw2v5x-meson-0.61.2/bin/meson --internal gtkdoc --sourcedir=/build/umockdev-0.17.13 --builddir=/build/umockdev-0.17.13/build --subdir=docs/reference --headerdirs=/build/umockdev-0.17.13/build --mainfile=umockdev-docs.xml --modulename=umockdev --moduleversion= --mode=auto --gtkdoc-scan=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-scan --gtkdoc-scangobj=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-scangobj --gtkdoc-mkdb=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-mkdb --gtkdoc-mkhtml=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-mkhtml --gtkdoc-fixxref=/nix/store/n55ybhsaqp7alvpi7878wnqk2n6ry6xp-gtk-doc-1.33.2/bin/gtkdoc-fixxref --htmlargs= --scanargs=--ignore-decorators@@VALA_EXTERN --scanobjsargs= --gobjects-types-file=/build/umockdev-0.17.13/docs/reference/umockdev.types --fixxrefargs= --mkdbargs= --html-assets= --content-files=/build/umockdev-0.17.13/build/docs/reference/version.xml --expand-content-files= --ignore-headers=uevent_sender.h@@ioctl_tree.h@@debug.h --installdir= --cc=aarch64-unknown-linux-gnu-gcc --ld=aarch64-unknown-linux-gnu-gcc --cflags=-I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/glib-2.0 -I/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib/glib-2.0/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include -I/nix/store/jnrniljmhip62x6nycvcl3pllx55cd9l-glib-aarch64-unknown-linux-gnu-2.72.3-dev/include/gio-unix-2.0 -I/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/include -Werror=missing-prototypes -Werror=strict-prototypes -Werror=nested-externs -Werror=pointer-arith -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=format-security -Werror=format=2 -Werror=unused-variable -Werror=return-type -Werror=uninitialized -Wcast-align -Wno-error=pragmas --ldflags=-L/build/umockdev-0.17.13/build/ -Wl,-rpath,/build/umockdev-0.17.13/build/ -lumockdev -L/nix/store/dfy1ajhqbz8ma60s3q9zqgirgyjv668r-glib-aarch64-unknown-linux-gnu-2.72.3/lib -lglib-2.0 -lgobject-2.0 -lgio-2.0 -ludev -lutil -L/nix/store/ynha2wg9nl4hrhys9il9j5vm72lmwxfj-libpcap-aarch64-unknown-linux-gnu-1.10.1/lib -lpcap' exit code 1, stopped
FAILED: meson-install
/nix/store/v35hli0b3na323sjh7q5057pxmqw2v5x-meson-0.61.2/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
```

I'll take a quick look to see if it's easily fixable.

Edit: it seems an issue related to the gobject fixes Artturin has looked into lately

Lazy fix here:

```diff
diff --git a/pkgs/development/libraries/umockdev/default.nix b/pkgs/development/libraries/umockdev/default.nix
index 60d74f43b6a..6069a7bf154 100644
--- a/pkgs/development/libraries/umockdev/default.nix
+++ b/pkgs/development/libraries/umockdev/default.nix
@@ -21,7 +21,8 @@ stdenv.mkDerivation rec {
   pname = "umockdev";
   version = "0.17.13";
 
-  outputs = [ "bin" "out" "dev" "devdoc" ];
+  outputs = [ "bin" "out" "dev" ]
+    ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "devdoc";
 
   src = fetchurl {
     url = "https://github.com/martinpitt/umockdev/releases/download/${version}/${pname}-${version}.tar.xz";
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gobject-introspection
     glib
     systemd
     libgudev
@@ -58,7 +60,7 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dgtk_doc=true"
+    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
   ];
 
   doCheck = true;
```

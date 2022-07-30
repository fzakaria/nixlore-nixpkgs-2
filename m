From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] TODO! gspell: partial cross fix
Date: Sat, 30 Jul 2022 18:58:20 +0000
Message-ID: <184023.patch.78b6ea112dec@nixpkgs.nixlore.dev>
In-Reply-To: <184023@nixpkgs.nixlore.dev>
References: <184023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184023/commits/78b6ea112dec35dfee41e7a9b5cd053280e72022
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently fails with
```
gspell-aarch64-unknown-linux-gnu>   GISCAN   Gspell-1.gir
gspell-aarch64-unknown-linux-gnu> /build/gspell-1.11.1/gspell/tmp-introspectw7ylnm6h/.libs/Gspell-1: error while loading shared libraries: libgspell-1.so.2: cannot open shared object file: No such file or directory
gspell-aarch64-unknown-linux-gnu> Command '['/nix/store/1gkf97ssiw7j5vqg89k18f4x306k63rr-qemu-7.0.0/bin/qemu-aarch64', '/build/gspell-1.11.1/gspell/tmp-introspectw7ylnm6h/.libs/Gspell-1', '--introspect-dump=/build/gspell-1.11.1/gspell/tmp-introspectw7ylnm6h/functions.txt,/build/gspel
l-1.11.1/gspell/tmp-introspectw7ylnm6h/dump.xml']' returned non-zero exit status 127.
gspell-aarch64-unknown-linux-gnu> make[4]: *** [/nix/store/dg5dffwl678cbxr3q2cqbqvnig31dhlc-gobject-introspection-aarch64-unknown-linux-gnu-1.72.0-dev/share/gobject-introspection-1.0/Makefile.introspection:156: Gspell-1.gir] Error 1
```

many other packages which don't use meson fail with a error like that
too. might be because of `./pkgs/development/libraries/gobject-introspection/absolute_gir_path.patch`
---
 pkgs/development/libraries/gspell/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gspell/default.nix b/pkgs/development/libraries/gspell/default.nix
index d4bd149e64e3..8003729a740f 100644
--- a/pkgs/development/libraries/gspell/default.nix
+++ b/pkgs/development/libraries/gspell/default.nix
@@ -1,4 +1,5 @@
 { lib, stdenv
+, buildPackages
 , fetchurl
 , pkg-config
 , libxml2
@@ -38,10 +39,11 @@ stdenv.mkDerivation rec {
     libxml2
     autoreconfHook
     gtk-doc
+    glib
   ];
 
   buildInputs = [
-    glib
+    gobject-introspection
     gtk3
     icu
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -53,6 +55,11 @@ stdenv.mkDerivation rec {
     enchant2
   ];
 
+  configureFlags = [
+    "GLIB_COMPILE_RESOURCES=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
+    "GLIB_MKENUMS=${lib.getDev buildPackages.glib}/bin/glib-mkenums"
+  ];
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;

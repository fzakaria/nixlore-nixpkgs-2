From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: fix cross-compilation
Date: Tue, 29 Mar 2022 07:41:57 +0000
Message-ID: <166199.patch.a8d41e750050@nixpkgs.nixlore.dev>
In-Reply-To: <166199@nixpkgs.nixlore.dev>
References: <166199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166199/commits/a8d41e7500500cd00fbfa14c7d1f700084df9c4a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently pkgsCross.aarch64-multiplatform.gobject-introspection does
not build due to breakage in (a) generating the docs and (b)
generating the introspection data.

There really isn't proper support in gobject-introspection for
cross-compiles with -Dintrospection=true, just a collection of hacks
in meson_options.txt that are rumored to be useful somehow.  I have
not been able to find any reports of people actually getting this to
work.

Let's disable the docs and introspection data for cross-compiles,
since a build without docs or introspection is still very useful, and
definitely more useful than no build at all.
---
 .../libraries/gobject-introspection/default.nix     | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index b457331983aa..52b6d5afc7c0 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -4,6 +4,7 @@
 , glib
 , flex
 , bison
+, buildPackages
 , meson
 , ninja
 , gtk-doc
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
 
   # outputs TODO: share/gobject-introspection-1.0/tests is needed during build
   # by pygobject3 (and maybe others), but it's only searched in $out
-  outputs = [ "out" "dev" "devdoc" "man" ];
+  outputs = [ "out" "dev" ] ++ lib.optionals (stdenv.hostPlatform==stdenv.buildPlatform) [ "devdoc" ] ++ [ "man" ];
   outputBin = "dev";
 
   src = fetchurl {
@@ -62,7 +63,7 @@ stdenv.mkDerivation rec {
     pkg-config
     flex
     bison
-    gtk-doc
+    buildPackages.gtk-doc
     docbook-xsl-nons
     docbook_xml_dtd_45
     python3
@@ -86,7 +87,13 @@ stdenv.mkDerivation rec {
     "--datadir=${placeholder "dev"}/share"
     "-Ddoctool=disabled"
     "-Dcairo=disabled"
-    "-Dgtk_doc=true"
+    "-Dgtk_doc=${if stdenv.hostPlatform == stdenv.buildPlatform then "true" else "false"}"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # build_introspection_data is broken for cross-compiles due to use
+    # of run_command(); it fails with "ERROR: An exe_wrapper is needed
+    # but was not found. Please define one in cross file and check the
+    # command and/or add it to PATH."
+    "-Dbuild_introspection_data=false"
   ];
 
   doCheck = !stdenv.isAarch64;

From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wkhtmltopdf: fix build with gcc9
Date: Wed, 26 Aug 2020 14:29:42 +0000
Message-ID: <96379.patch.29b70864c077@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379/commits/29b70864c077e1b7c43028a4ce99ddfa158a9895
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf/default.nix   | 11 ++++++++--
 .../tools/graphics/wkhtmltopdf/qt4-gcc9.patch | 20 +++++++++++++++++++
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/graphics/wkhtmltopdf/qt4-gcc9.patch

diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
index e88aef78e789..ac9567fca712 100644
--- a/pkgs/tools/graphics/wkhtmltopdf/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, qt4, fontconfig, freetype, libpng, zlib, libjpeg
+{ stdenv, fetchFromGitHub, removeReferencesTo
+, qt4, fontconfig, freetype, libpng, zlib, libjpeg
 , openssl, libX11, libXext, libXrender, lib }:
 
 # wkhtmltopdf is a weird beast.
@@ -47,7 +48,7 @@ let
       "qt4-openssl-1.1.patch"
       "libressl.patch"
       "qt4-gcc6.patch" ];
-    patches = builtins.filter (
+    patches = [ ./qt4-gcc9.patch ] ++ builtins.filter (
       patch: ! lib.any (exclude: builtins.baseNameOf patch == exclude)
                        excludePatches ) oldAttrs.patches;
     configureFlags =
@@ -146,6 +147,8 @@ stdenv.mkDerivation rec {
     sha256 = "0m2zy986kzcpg0g3bvvm815ap9n5ann5f6bdy7pfj6jv482bm5mg";
   };
 
+  nativeBuildInputs = [ removeReferencesTo ];
+
   buildInputs = [
     wkQt fontconfig freetype libpng zlib libjpeg openssl
     libX11 libXext libXrender
@@ -159,6 +162,10 @@ stdenv.mkDerivation rec {
 
   configurePhase = "qmake wkhtmltopdf.pro INSTALLBASE=$out";
 
+  postFixup = ''
+    remove-references-to -t ${wkQt} $out/bin/* $out/lib/*
+  '';
+
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/tools/graphics/wkhtmltopdf/qt4-gcc9.patch b/pkgs/tools/graphics/wkhtmltopdf/qt4-gcc9.patch
new file mode 100644
index 000000000000..64895d2fba67
--- /dev/null
+++ b/pkgs/tools/graphics/wkhtmltopdf/qt4-gcc9.patch
@@ -0,0 +1,20 @@
+--- a/configure
++++ b/configure
+@@ -7744,7 +7744,7 @@
+     *-g++*)
+ 	# Check gcc's version
+ 	case "$(${QMAKE_CONF_COMPILER} -dumpversion)" in
+-	    8*|7*|6*|5*|4*|3.4*)
++	    *)
+ 		;;
+             3.3*)
+                 canBuildWebKit="no"
+@@ -8060,7 +8060,7 @@
+     3.*)
+         COMPILER_VERSION="3.*"
+         ;;
+-    8*|7*|6*|5*|4.*)
++    *)
+         COMPILER_VERSION="4"
+         ;;
+     *)

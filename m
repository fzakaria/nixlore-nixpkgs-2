From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Wed, 26 May 2021 00:32:28 +0000
Message-ID: <124333.c848371199@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-848371199
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also something like this:

```patch
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -3,7 +3,6 @@
 , boost
 , cairo
 , cmake
-, double-conversion
 , fetchurl
 , gettext
 , ghostscript
@@ -21,6 +20,7 @@
 , libexif
 , libpng
 , librevenge
+, lib2geom
 , librsvg
 , libsigcxx
 , libsoup
@@ -83,6 +83,10 @@ stdenv.mkDerivation rec {
       --replace "call('ps2pdf'" "call('${ghostscript}/bin/ps2pdf'"
     patchShebangs share/templates
     patchShebangs man/fix-roff-punct
+
+    # double-conversion is a dependency of 2geom
+    substituteInPlace CMakeScripts/DefineDependsandFlags.cmake \
+      --replace 'find_package(DoubleConversion REQUIRED)' ""
   '';
 
   nativeBuildInputs = [
@@ -101,7 +105,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boehmgc
     boost
-    double-conversion
     gettext
     glib
     glib-networking
@@ -114,6 +117,7 @@ stdenv.mkDerivation rec {
     libexif
     libpng
     librevenge
+    lib2geom
     librsvg # for loading icons
     libsigcxx
     libsoup

```

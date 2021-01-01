From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pillow: Add libxcb support
Date: Fri, 01 Jan 2021 04:27:10 +0000
Message-ID: <108094.patch.d5f38c37288f@nixpkgs.nixlore.dev>
In-Reply-To: <108094@nixpkgs.nixlore.dev>
References: <108094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108094/commits/d5f38c37288f22d8f6b8c47a92bcf3d67ccb5138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 9 ++++-----
 pkgs/top-level/python-packages.nix                 | 2 +-
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 199bdae8fc25..1cca290ab559 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -1,6 +1,6 @@
 { stdenv, buildPythonPackage, fetchPypi, isPyPy
 , olefile
-, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
+, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11,libxcb
 , openjpeg, libimagequant
 , pyroma, numpy, pytestCheckHook
 , isPy3k
@@ -30,8 +30,7 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook pyroma numpy ];
 
-  buildInputs = [
-    freetype libjpeg openjpeg libimagequant zlib libtiff libwebp tcl lcms2 ]
+  buildInputs = [ freetype libjpeg openjpeg libimagequant zlib libtiff libwebp tcl lcms2 libxcb ]
     ++ stdenv.lib.optionals (isPyPy) [ tk libX11 ];
 
   # NOTE: we use LCMS_ROOT as WEBP root since there is not other setting for webp.
@@ -57,8 +56,8 @@ buildPythonPackage rec {
             s|^TIFF_ROOT =.*$|TIFF_ROOT = ${libinclude libtiff}|g ;
             s|^TCL_ROOT=.*$|TCL_ROOT = ${libinclude' tcl}|g ;
             s|self\.disable_platform_guessing = None|self.disable_platform_guessing = True|g ;'
-    export LDFLAGS="-L${libwebp}/lib"
-    export CFLAGS="-I${libwebp}/include"
+    export LDFLAGS="-L${libwebp}/lib -L${libxcb}/lib"
+    export CFLAGS="-I${libwebp}/include -I${libxcb.dev}/include"
   ''
   # Remove impurities
   + stdenv.lib.optionalString stdenv.isDarwin ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb5d8e784e9c..9388a327f913 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4648,7 +4648,7 @@ in {
   else
     callPackage ../development/python-modules/pillow {
       inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
-      inherit (pkgs.xorg) libX11;
+      inherit (pkgs.xorg) libX11 libxcb;
     };
 
   pims = callPackage ../development/python-modules/pims { };

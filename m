From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fix: build wkhtmltopdf with patched Qt4
Date: Wed, 26 Aug 2020 14:29:41 +0000
Message-ID: <96379.patch.30126d68b6f5@nixpkgs.nixlore.dev>
In-Reply-To: <96379@nixpkgs.nixlore.dev>
References: <96379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96379/commits/30126d68b6f5951ba443f8bd2d072c122f35943c
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wkhtmltopdf/default.nix | 151 ++++++++++++++++++--
 1 file changed, 141 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
index 093ab9ad5c43..e88aef78e789 100644
--- a/pkgs/tools/graphics/wkhtmltopdf/default.nix
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -1,10 +1,143 @@
-{ mkDerivation, lib, fetchFromGitHub, qtwebkit, qtsvg, qtxmlpatterns
-, fontconfig, freetype, libpng, zlib, libjpeg
-, openssl, libX11, libXext, libXrender }:
+{ stdenv, fetchFromGitHub, qt4, fontconfig, freetype, libpng, zlib, libjpeg
+, openssl, libX11, libXext, libXrender, lib }:
 
-mkDerivation rec {
+# wkhtmltopdf is a weird beast.
+#
+# Most of the functionality is derived from an older QT version providing
+# webkit applied with a bunch of fixes that never made it upstream.
+#
+# See https://wkhtmltopdf.org/status.html for details and whether things have
+# changed.
+#
+# For the 0.12 release series we came to the conclusion that we simply have to
+# use the patched QT version - otherwise weird output bugs will creep in.
+#
+# NixOS already provides a patched built of QT 4, some of which are already
+# applied in the patched QT version from wkhtmltopdf, so we deselect those.
+#
+# Previously (before this solution here) we thought that individual versions
+# of wkhtmltopdf like 0.12.3, 0.12.4, 0.12.5 had different bugs that users
+# were experiencing, but the "patched QT" fix seems to have shown us that 
+# NixOS (and our own builds) didn't properly include the patched QT version
+# all the time.
+#
+# As a history of this code, here are the bugs we had in our hands:
+#
+# * #128175 triggered a full review of this code and has shown us that 
+#   we maybe do not need pin the versions but need to be careful about 
+#   including the right version of QT.
+#
+
+let 
+  wkQt = qt4.overrideAttrs (oldAttrs: rec {
+    name = "qt-mod-4.8.7-7480f44";
+    enableParallelBuilding = true;
+    src = fetchFromGitHub {
+      owner  = "wkhtmltopdf";
+      repo   = "qt";
+      # This needs to be the exact revision that wkhtmltopdf revers to in its
+      # git submodule matching the release tag of wkhtmltopdf
+      rev    = "7480f44f696fb7db1d473cf447a2c99a656789a9";
+      sha256 = "10v93ffvjzibfda8p890nxxbh9rj23plvqrm1r0fi440phygkbkk";
+    };
+    # The QT version maintained by wkhtmltopdf already includes a number of
+    # the NixOS QT4 patches, so those need to be filtered out.
+    excludePatches = [
+      "clang-5-darwin.patch"
+      "qt4-openssl-1.1.patch"
+      "libressl.patch"
+      "qt4-gcc6.patch" ];
+    patches = builtins.filter (
+      patch: ! lib.any (exclude: builtins.baseNameOf patch == exclude)
+                       excludePatches ) oldAttrs.patches;
+    configureFlags =
+      ''
+        -dbus-linked
+        -glib
+        -no-separate-debug-info
+        -openssl-linked
+        -qdbus
+        -v
+      ''
+      + # This is taken from the wkhtml build script that we don't run
+      ''
+        -confirm-license
+        -exceptions
+        -fast
+        -graphicssystem raster
+        -iconv
+        -largefile
+        -no-3dnow
+        -no-accessibility
+        -no-audio-backend
+        -no-avx
+        -no-cups
+        -no-dbus
+        -no-declarative
+        -no-glib
+        -no-gstreamer
+        -no-gtkstyle
+        -no-icu
+        -no-javascript-jit
+        -no-libmng
+        -no-libtiff
+        -nomake demos
+        -nomake docs
+        -nomake examples
+        -nomake tests
+        -nomake tools
+        -nomake translations
+        -no-mitshm
+        -no-mmx
+        -no-multimedia
+        -no-nas-sound
+        -no-neon
+        -no-nis
+        -no-opengl
+        -no-openvg
+        -no-pch
+        -no-phonon
+        -no-phonon-backend
+        -no-qt3support
+        -no-rpath
+        -no-scripttools
+        -no-sm
+        -no-sql-ibase
+        -no-sql-mysql
+        -no-sql-odbc
+        -no-sql-psql
+        -no-sql-sqlite
+        -no-sql-sqlite2
+        -no-sse
+        -no-sse2
+        -no-sse3
+        -no-sse4.1
+        -no-sse4.2
+        -no-ssse3
+        -no-stl
+        -no-xcursor
+        -no-xfixes
+        -no-xinerama
+        -no-xinput
+        -no-xkb
+        -no-xrandr
+        -no-xshape
+        -no-xsync
+        -opensource
+        -release
+        -static
+        -system-libjpeg
+        -system-libpng
+        -system-zlib
+        -webkit 
+        -xmlpatterns
+      '';
+  });
+in 
+
+stdenv.mkDerivation rec {
   version = "0.12.6";
-  pname = "wkhtmltopdf";
+  name = "wkhtmltopdf-${version}";
 
   src = fetchFromGitHub {
     owner  = "wkhtmltopdf";
@@ -14,9 +147,8 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    fontconfig freetype libpng zlib libjpeg openssl
+    wkQt fontconfig freetype libpng zlib libjpeg openssl
     libX11 libXext libXrender
-    qtwebkit qtsvg qtxmlpatterns
   ];
 
   prePatch = ''
@@ -29,15 +161,14 @@ mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
-    homepage = "https://wkhtmltopdf.org/";
+  meta = with stdenv.lib; {
+    homepage = https://wkhtmltopdf.org/;
     description = "Tools for rendering web pages to PDF or images";
     longDescription = ''
       wkhtmltopdf and wkhtmltoimage are open source (LGPL) command line tools
       to render HTML into PDF and various image formats using the QT Webkit
       rendering engine. These run entirely "headless" and do not require a
       display or display service.
-
       There is also a C library, if you're into that kind of thing.
     '';
     license = licenses.gpl3Plus;

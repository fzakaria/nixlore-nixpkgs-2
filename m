From: "Alex Whitt" <alex.joseph.whitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seamly2d: respond to review comments
Date: Tue, 29 Nov 2022 14:31:54 +0000
Message-ID: <203614.patch.ed09c836d533@nixpkgs.nixlore.dev>
In-Reply-To: <203614@nixpkgs.nixlore.dev>
References: <203614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203614/commits/ed09c836d533e78f3565be25562967ed013ee351
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/seamly2d/default.nix             | 34 +++++++------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/graphics/seamly2d/default.nix b/pkgs/applications/graphics/seamly2d/default.nix
index 035ebaee0628..bd8316b953f0 100644
--- a/pkgs/applications/graphics/seamly2d/default.nix
+++ b/pkgs/applications/graphics/seamly2d/default.nix
@@ -2,7 +2,6 @@
   addOpenGLRunpath, poppler_utils, qtxmlpatterns, qtsvg, mesa, gcc, xvfb-run,
   fontconfig, freetype, xorg, ccache, qmake, python3, qttools, git
 }:
-with lib;
 let
   qtPython = python3.withPackages (pkgs: with pkgs; [ pyqt5 ]);
 in
@@ -21,22 +20,20 @@ stdenv.mkDerivation rec {
     git
     qtPython
     qtbase
-    addOpenGLRunpath
     poppler_utils
     qtxmlpatterns
     qtsvg
     mesa
-    gcc
-    xvfb-run
-    fontconfig
     freetype
     xorg.libXi
     xorg.libXrender
     xorg.libxcb
-    ccache
   ];
 
   nativeBuildInputs = [
+    addOpenGLRunpath
+    xvfb-run
+    fontconfig
     wrapQtAppsHook
     qmake
     qttools
@@ -44,16 +41,16 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace common.pri \
-      --replace '$$[QT_INSTALL_HEADERS]/QtXmlPatterns' '${getDev qtxmlpatterns}/include/QtXmlPatterns' \
-      --replace '$$[QT_INSTALL_HEADERS]/QtSvg' '${getDev qtsvg}/include/QtSvg' \
-      --replace '$$[QT_INSTALL_HEADERS]/' '${getDev qtbase}/include/' \
-      --replace '$$[QT_INSTALL_HEADERS]' '${getDev qtbase}'
+      --replace '$$[QT_INSTALL_HEADERS]/QtXmlPatterns' '${lib.getDev qtxmlpatterns}/include/QtXmlPatterns' \
+      --replace '$$[QT_INSTALL_HEADERS]/QtSvg' '${lib.getDev qtsvg}/include/QtSvg' \
+      --replace '$$[QT_INSTALL_HEADERS]/' '${lib.getDev qtbase}/include/' \
+      --replace '$$[QT_INSTALL_HEADERS]' '${lib.getDev qtbase}'
     substituteInPlace src/app/translations.pri \
-      --replace '$$[QT_INSTALL_BINS]/$$LRELEASE' '${getDev qttools}/bin/lrelease'
+      --replace '$$[QT_INSTALL_BINS]/$$LRELEASE' '${lib.getDev qttools}/bin/lrelease'
     substituteInPlace src/app/seamly2d/mainwindowsnogui.cpp \
-      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${getBin poppler_utils}/bin/pdftops"'
+      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler_utils}/bin/pdftops"'
     substituteInPlace src/libs/vwidgets/export_format_combobox.cpp \
-      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${getBin poppler_utils}/bin/pdftops"'
+      --replace 'define PDFTOPS "pdftops"' 'define PDFTOPS "${lib.getBin poppler_utils}/bin/pdftops"'
     substituteInPlace src/app/seamlyme/mapplication.cpp \
       --replace 'diagrams.rcc' '../share/diagrams.rcc'
   '';
@@ -69,8 +66,6 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
-  enableParallelBuilding = true;
-
   postInstall = ''
     mv $out/usr/share $out/
     rmdir $out/usr
@@ -78,9 +73,6 @@ stdenv.mkDerivation rec {
     mv $out/share/seamly2d/* $out/share/.
     rmdir $out/share/seamly2d
 
-    mkdir -p $out/share/man/man1
-    gzip -9c dist/debian/seamly2d.1 > $out/share/man/man1/seamly2d.1.gz
-
     mkdir -p $out/share/mime/packages
     cp dist/debian/seamly2d.sharedmimeinfo $out/share/mime/packages/seamly2d.xml
   '';
@@ -88,8 +80,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Open source patternmaking software";
     homepage = "https://seamly.net/";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ WhittlesJr ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ WhittlesJr ];
   };
 }

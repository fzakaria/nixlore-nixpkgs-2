From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5Packages.okular: add option to build without qtspeech
Date: Sun, 25 Dec 2022 20:06:12 +0000
Message-ID: <207723.patch.e772ade40ac7@nixpkgs.nixlore.dev>
In-Reply-To: <207723@nixpkgs.nixlore.dev>
References: <207723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207723/commits/e772ade40ac721e48a1897672b517e3babeb7c17
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/okular.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/kde/okular.nix b/pkgs/applications/kde/okular.nix
index f2f563042224..e2d468b4ff7b 100644
--- a/pkgs/applications/kde/okular.nix
+++ b/pkgs/applications/kde/okular.nix
@@ -1,23 +1,25 @@
-{
-  stdenv, mkDerivation, lib,
-  extra-cmake-modules, kdoctools,
-  breeze-icons, chmlib, discount, djvulibre, ebook_tools, kactivities,
-  karchive, kbookmarks, kcompletion, kconfig, kconfigwidgets, kcoreaddons,
-  kdbusaddons, kdegraphics-mobipocket, kiconthemes, kjs, khtml, kio, kparts,
-  kpty, kpurpose, kwallet, kwindowsystem, libkexiv2, libspectre, libzip, phonon, poppler,
-  qca-qt5, qtdeclarative, qtsvg, threadweaver, kcrash, qtspeech
+{ stdenv, mkDerivation, lib
+, extra-cmake-modules, kdoctools
+, breeze-icons, chmlib, discount, djvulibre, ebook_tools, kactivities
+, karchive, kbookmarks, kcompletion, kconfig, kconfigwidgets, kcoreaddons
+, kdbusaddons, kdegraphics-mobipocket, kiconthemes, kjs, khtml, kio, kparts
+, kpty, kpurpose, kwallet, kwindowsystem, libkexiv2, libspectre, libzip, phonon, poppler
+, qca-qt5, qtdeclarative, qtsvg, threadweaver, kcrash
+, withSpeech ? true, qtspeech
 }:
 
 mkDerivation {
   pname = "okular";
+
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
+
   buildInputs = [
     breeze-icons discount djvulibre ebook_tools kactivities karchive kbookmarks
     kcompletion kconfig kconfigwidgets kcoreaddons kdbusaddons
     kdegraphics-mobipocket kiconthemes kjs khtml kio kparts kpty kpurpose kwallet
     kwindowsystem libkexiv2 libspectre libzip phonon poppler qca-qt5
-    qtdeclarative qtsvg threadweaver kcrash qtspeech chmlib
-  ];
+    qtdeclarative qtsvg threadweaver kcrash chmlib
+  ] ++ lib.optional withSpeech qtspeech;
 
   # InitialPreference values are too high and end up making okular
   # default for anything considered text/plain. Resetting to 1, which
@@ -27,6 +29,8 @@ mkDerivation {
       --replace InitialPreference=3 InitialPreference=1
   '';
 
+  cmakeFlags = lib.optional (!withSpeech) "-DFORCE_NOT_REQUIRED_DEPENDENCIES=Qt5TextToSpeech";
+
   meta = with lib; {
     homepage = "http://www.kde.org";
     description = "KDE document viewer";

From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gmic: cosmetic changes
Date: Sat, 29 Apr 2023 20:31:52 +0000
Message-ID: <228986.patch.136b947128c7@nixpkgs.nixlore.dev>
In-Reply-To: <228986@nixpkgs.nixlore.dev>
References: <228986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228986/commits/136b947128c7fa19cc76d4d31f89eeb7a897d48c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reorder input set
- use rec-less, finalAttrs-style attributes
- include cimg and gmic to passthru.tests
- use `preConfigure` instead of `sourceRoot`
- remove nested `with` from meta attributes
---
 pkgs/tools/graphics/gmic-qt/default.nix | 71 ++++++++++++++-----------
 1 file changed, 40 insertions(+), 31 deletions(-)

diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
index a0cdf18ffced..f12a5b4da5c5 100644
--- a/pkgs/tools/graphics/gmic-qt/default.nix
+++ b/pkgs/tools/graphics/gmic-qt/default.nix
@@ -1,26 +1,27 @@
 { lib
 , stdenv
-, variant ? "standalone"
 , fetchzip
+, cimg
 , cmake
-, pkg-config
-, ninja
-, wrapQtAppsHook
-, opencv3
-, openexr
-, graphicsmagick
+, curl
 , fftw
-, zlib
+, gimp
+, gimpPlugins
+, gmic
+, graphicsmagick
 , libjpeg
-, libtiff
 , libpng
-, curl
-, gimp ? null
-, gmic
+, libtiff
+, ninja
+, nix-update-script
+, opencv3
+, openexr
+, pkg-config
 , qtbase
 , qttools
-, nix-update-script
-, gimpPlugins
+, wrapQtAppsHook
+, zlib
+, variant ? "standalone"
 }:
 
 let
@@ -40,21 +41,23 @@ let
 
 in
 
-assert lib.assertMsg (builtins.hasAttr variant variants) "gmic-qt variant “${variant}” is not supported. Please use one of ${lib.concatStringsSep ", " (builtins.attrNames variants)}.";
+assert lib.assertMsg
+  (builtins.hasAttr variant variants)
+  "gmic-qt variant \"${variant}\" is not supported. Please use one of ${lib.concatStringsSep ", " (builtins.attrNames variants)}.";
 
-assert lib.assertMsg (builtins.all (d: d != null) variants.${variant}.extraDeps or []) "gmic-qt variant “${variant}” is missing one of its dependencies.";
+assert lib.assertMsg
+  (builtins.all (d: d != null) variants.${variant}.extraDeps or [])
+  "gmic-qt variant \"${variant}\" is missing one of its dependencies.";
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
   version = "3.2.4";
 
   src = fetchzip {
-    url = "https://gmic.eu/files/source/gmic_${version}.tar.gz";
+    url = "https://gmic.eu/files/source/gmic_${finalAttrs.version}.tar.gz";
     hash = "sha256-FJ2zlsah/3Jf5ie4UhQsPvMoxDMc6iHl3AkhKsZSuqE=";
   };
 
-  sourceRoot = "source/gmic-qt";
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -77,11 +80,9 @@ stdenv.mkDerivation rec {
     curl
   ] ++ variants.${variant}.extraDeps or [];
 
-  cmakeFlags = [
-    "-DGMIC_QT_HOST=${if variant == "standalone" then "none" else variant}"
-    "-DENABLE_SYSTEM_GMIC=ON"
-    "-DENABLE_DYNAMIC_LINKING=ON"
-  ];
+  preConfigure = ''
+    cd gmic-qt
+  '';
 
   postPatch = ''
     patchShebangs \
@@ -89,6 +90,12 @@ stdenv.mkDerivation rec {
       translations/lrelease.sh
   '';
 
+  cmakeFlags = [
+    "-DGMIC_QT_HOST=${if variant == "standalone" then "none" else variant}"
+    "-DENABLE_SYSTEM_GMIC=ON"
+    "-DENABLE_DYNAMIC_LINKING=ON"
+  ];
+
   postFixup = lib.optionalString (variant == "gimp") ''
     echo "wrapping $out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
     wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
@@ -97,17 +104,19 @@ stdenv.mkDerivation rec {
   passthru = {
     tests = {
       gimp-plugin = gimpPlugins.gmic;
+      # Needs to update them all in lockstep.
+      inherit cimg gmic;
     };
 
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
-    description = variants.${variant}.description;
+  meta = {
     homepage = "http://gmic.eu/";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.lilyinstarlight ];
-    platforms = platforms.unix;
+    inherit (variants.${variant}) description;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.lilyinstarlight ];
+    platforms = lib.platforms.unix;
     mainProgram = "gmic_qt";
   };
-}
+})

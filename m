From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ldtk: use finalAttrs pattern with mkDerivation instead of rec
Date: Fri, 09 Jun 2023 06:27:43 +0000
Message-ID: <236792.patch.82fcb009daaa@nixpkgs.nixlore.dev>
In-Reply-To: <236792@nixpkgs.nixlore.dev>
References: <236792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236792/commits/82fcb009daaacb6e0cd1aedaf44df7277055bf52
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24114b5f834cfa732781e1cf901ab07ef995caab)
---
 pkgs/applications/editors/ldtk/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
index 2777c260a664..48d635138326 100644
--- a/pkgs/applications/editors/ldtk/default.nix
+++ b/pkgs/applications/editors/ldtk/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, copyDesktopItems, unzip
 , appimage-run }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ldtk";
   version = "1.3.3";
 
   src = fetchurl {
-    url = "https://github.com/deepnight/ldtk/releases/download/v${version}/ubuntu-distribution.zip";
+    url = "https://github.com/deepnight/ldtk/releases/download/v${finalAttrs.version}/ubuntu-distribution.zip";
     hash = "sha256-egvAe4nAzPDBeTaAzrqhlDsG60bGNnKXB5Vt16vIZrQ";
   };
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     runHook preUnpack
 
     unzip $src
-    appimage-run -x src 'LDtk ${version} installer.AppImage'
+    appimage-run -x src 'LDtk ${finalAttrs.version} installer.AppImage'
 
     runHook postUnpack
   '';
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 'LDtk ${version} installer.AppImage' $out/share/ldtk.AppImage
+    install -Dm644 'LDtk ${finalAttrs.version} installer.AppImage' $out/share/ldtk.AppImage
     makeWrapper ${appimage-run}/bin/appimage-run $out/bin/ldtk \
       --add-flags $out/share/ldtk.AppImage
     install -Dm644 src/ldtk.png $out/share/icons/hicolor/1024x1024/apps/ldtk.png
@@ -50,10 +50,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Modern, lightweight and efficient 2D level editor";
     homepage = "https://ldtk.io/";
-    changelog = "https://github.com/deepnight/ldtk/releases/tag/v${version}";
+    changelog = "https://github.com/deepnight/ldtk/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ felschr ];
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
   };
-}
+})

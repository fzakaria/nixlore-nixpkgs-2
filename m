From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] sharedown: use yarnSetupHook
Date: Sun, 07 Nov 2021 19:58:15 +0000
Message-ID: <145004.patch.ed3ba5cd43fb@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/ed3ba5cd43fbbf63d708570b2700ac3469547ff4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sharedown/default.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/sharedown/default.nix b/pkgs/tools/misc/sharedown/default.nix
index 0dd4c230566c..ba51b440762a 100644
--- a/pkgs/tools/misc/sharedown/default.nix
+++ b/pkgs/tools/misc/sharedown/default.nix
@@ -7,6 +7,7 @@
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
+, yarnSetupHook
 , yarn2nix-moretea
 , chromium
 }:
@@ -25,6 +26,7 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
+    yarnSetupHook
   ];
 
   desktopItems = [
@@ -40,6 +42,13 @@ stdenvNoCC.mkDerivation rec {
 
   dontBuild = true;
 
+  prePatch = ''
+    cp ${./yarn.lock} ./yarn.lock
+    chmod u+w yarn.lock
+  '';
+  offlineCache = yarn2nix-moretea.importOfflineCache ./yarndeps.nix;
+  yarnFlags = yarnSetupHook.defaultYarnFlags ++ [ "--production" ];
+
   installPhase =
     let
       binPath = lib.makeBinPath ([
@@ -47,18 +56,6 @@ stdenvNoCC.mkDerivation rec {
         yt-dlp
       ]);
 
-      modules = yarn2nix-moretea.mkYarnModules {
-        name = "${pname}-modules-${version}";
-        inherit pname version;
-
-        yarnFlags = yarn2nix-moretea.defaultYarnFlags ++ [
-          "--production"
-        ];
-
-        packageJSON = "${src}/package.json";
-        yarnLock = ./yarn.lock;
-        yarnNix = ./yarndeps.nix;
-      };
     in
     ''
       runHook preInstall
@@ -66,7 +63,7 @@ stdenvNoCC.mkDerivation rec {
       mkdir -p "$out/bin" "$out/share/Sharedown" "$out/share/applications" "$out/share/icons/hicolor/512x512/apps"
 
       # Electron app
-      cp -r *.js *.json sharedownlogo.png sharedown "${modules}/node_modules" "$out/share/Sharedown"
+      cp -r *.js *.json sharedownlogo.png sharedown node_modules "$out/share/Sharedown"
 
       # Desktop Launcher
       cp build/icon.png "$out/share/icons/hicolor/512x512/apps/Sharedown.png"

From: "tricktron" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postman: apply second round of suggestions from code review
Date: Fri, 18 Mar 2022 10:44:37 +0000
Message-ID: <164697.patch.182e95644c34@nixpkgs.nixlore.dev>
In-Reply-To: <164697@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697/commits/182e95644c34ee262441d6874a66c8d5a3debec6
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/web/postman/darwin.nix |  3 +--
 pkgs/development/web/postman/linux.nix  | 30 ++++++++++++-------------
 2 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/web/postman/darwin.nix b/pkgs/development/web/postman/darwin.nix
index 0eef1b057538..fcc4b03689f4 100644
--- a/pkgs/development/web/postman/darwin.nix
+++ b/pkgs/development/web/postman/darwin.nix
@@ -18,8 +18,7 @@ let
       arch = "64";
       sha256 = "sha256-kTgbqGPgOn5dyjL/IMl3hg2+VUfB+jpPJsqXof8UL+c=";
     };
-  }.${stdenvNoCC.hostPlatform.system}
-    or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+  }.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
 in
 
diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
index 47e28e1d0f2a..39c82c2b34ed 100644
--- a/pkgs/development/web/postman/linux.nix
+++ b/pkgs/development/web/postman/linux.nix
@@ -54,15 +54,17 @@ stdenv.mkDerivation rec {
 
   dontConfigure = true;
 
-  desktopItem = makeDesktopItem {
-    name = "postman";
-    exec = "postman";
-    icon = "postman";
-    comment = "API Development Environment";
-    desktopName = "Postman";
-    genericName = "Postman";
-    categories = [ "Development" ];
-  };
+  desktopItems = [
+      (makeDesktopItem {
+      name = "postman";
+      exec = "postman";
+      icon = "postman";
+      comment = "API Development Environment";
+      desktopName = "Postman";
+      genericName = "Postman";
+      categories = [ "Development" ];
+    })
+  ];
 
   buildInputs = [
     stdenv.cc.cc.lib
@@ -104,8 +106,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ wrapGAppsHook copyDesktopItems ];
 
-  desktopItems = [ desktopItem ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/postman
@@ -115,11 +115,9 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     ln -s $out/share/postman/postman $out/bin/postman
 
-    iconRootDir=$out/share/icons
-    iconSizeDir=$out/share/icons/hicolor/128x128/apps
-    mkdir -p $iconSizeDir
-    ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
-    ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    ln -s $out/share/postman/resources/app/assets/icon.png $out/share/icons/postman.png
+    ln -s $out/share/postman/resources/app/assets/icon.png $out/share/icons/hicolor/128x128/apps/postman.png
     runHook postInstall
   '';
 

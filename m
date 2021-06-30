From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cypress: Format with nixpkgs-fmt
Date: Wed, 30 Jun 2021 18:06:50 +0000
Message-ID: <128799.patch.9332afa7d301@nixpkgs.nixlore.dev>
In-Reply-To: <128799@nixpkgs.nixlore.dev>
References: <128799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128799/commits/9332afa7d30192d5e05a3a435be452e34c7140cc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 46 +++++++++++++-----------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index cf7d3481bf47..811a63b0cef8 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -1,19 +1,18 @@
-{
-  alsa-lib,
-  autoPatchelfHook,
-  callPackage,
-  fetchzip,
-  gnome2,
-  gtk2,
-  gtk3,
-  lib,
-  mesa,
-  nss,
-  stdenv,
-  udev,
-  unzip,
-  wrapGAppsHook,
-  xorg,
+{ alsa-lib
+, autoPatchelfHook
+, callPackage
+, fetchzip
+, gnome2
+, gtk2
+, gtk3
+, lib
+, mesa
+, nss
+, stdenv
+, udev
+, unzip
+, wrapGAppsHook
+, xorg
 }:
 
 stdenv.mkDerivation rec {
@@ -31,9 +30,16 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook unzip ];
 
   buildInputs = with xorg; [
-    libXScrnSaver libXdamage libXtst libxshmfence
+    libXScrnSaver
+    libXdamage
+    libXtst
+    libxshmfence
   ] ++ [
-    nss gtk2 alsa-lib gnome2.GConf gtk3
+    nss
+    gtk2
+    alsa-lib
+    gnome2.GConf
+    gtk3
     mesa # for libgbm
   ];
 
@@ -59,7 +65,7 @@ stdenv.mkDerivation rec {
     updateScript = ./update.sh;
 
     tests = {
-      example = callPackage ./cypress-example-kitchensink {};
+      example = callPackage ./cypress-example-kitchensink { };
     };
   };
 
@@ -67,7 +73,7 @@ stdenv.mkDerivation rec {
     description = "Fast, easy and reliable testing for anything that runs in a browser";
     homepage = "https://www.cypress.io";
     license = licenses.mit;
-    platforms = ["x86_64-linux"];
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ tweber mmahut ];
   };
 }

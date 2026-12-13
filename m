From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edmarketconnector: add dependencies for plugins and add way of adding custom dependencies via an override
Date: Sun, 13 Dec 2026 15:12:20 +0000
Message-ID: <601890.patch.b65ccb73351c@nixpkgs.nixlore.dev>
In-Reply-To: <601890@nixpkgs.nixlore.dev>
References: <601890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601890/commits/b65ccb73351c7367b5f8a9c768ec8e38f972599b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf68ca43b933b9c5706c92d0f029d9439615145a)
---
 pkgs/by-name/ed/edmarketconnector/package.nix | 64 +++++++++++++------
 1 file changed, 46 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ed/edmarketconnector/package.nix b/pkgs/by-name/ed/edmarketconnector/package.nix
index 3ae084e7e72c..05c65020c914 100644
--- a/pkgs/by-name/ed/edmarketconnector/package.nix
+++ b/pkgs/by-name/ed/edmarketconnector/package.nix
@@ -4,24 +4,17 @@
   stdenv,
   python3,
   makeWrapper,
+  rsync,
+  curl,
+  wmctrl,
+  libxcb-cursor,
+  libxkbcommon,
+  xwininfo,
+  xprop,
+  xclip,
+  wl-clipboard,
+  extraPluginDependencies ? [ ],
 }:
-let
-  pythonEnv = python3.buildEnv.override {
-    extraLibs = with python3.pkgs; [
-      tkinter
-      requests
-      pillow
-      (watchdog.overrideAttrs {
-        disabledTests = [
-          "test_select_fd" # Avoid `Too many open files` error. See https://github.com/gorakhargosh/watchdog/issues/1095
-        ];
-      })
-      semantic-version
-      psutil
-      tomli-w
-    ];
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "edmarketconnector";
   version = "6.1.2";
@@ -35,6 +28,41 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  pythonEnv = python3.buildEnv.override {
+    extraLibs = [
+      python3.pkgs.tkinter
+      python3.pkgs.requests
+      python3.pkgs.pillow
+      python3.pkgs.watchdog
+      python3.pkgs.semantic-version
+      python3.pkgs.psutil
+      python3.pkgs.tomli-w
+
+      # Plugin (from Plugin Browser) dependencies
+      # EDMC-BioScan
+      python3.pkgs.sqlalchemy
+
+      # EDMCHotkeys
+      python3.pkgs.python-xlib
+      python3.pkgs.six
+      # KeyD cant run via just the package, to use this plugin set "services.keyd.enable" to true in your NixOS config
+
+      # EDMCModernOverlay
+      rsync
+      curl
+      wmctrl
+      libxcb-cursor
+      libxkbcommon
+      xwininfo
+      xprop
+
+      # EDMC_GalaxyGPS
+      xclip
+      wl-clipboard # If you are using wayland, you might need to set an env var as well, follow https://github.com/Fenris159/EDMC_GalaxyGPS#linux-users---clipboard-setup in that case.
+    ]
+    ++ extraPluginDependencies;
+  };
+
   installPhase = ''
     runHook preInstall
 
@@ -44,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/share/applications/"
     ln -s "${finalAttrs.src}/io.edcd.EDMarketConnector.desktop" "$out/share/applications/"
 
-    makeWrapper ${pythonEnv}/bin/python $out/bin/edmarketconnector \
+    makeWrapper ${finalAttrs.pythonEnv}/bin/python $out/bin/edmarketconnector \
       --add-flags "${finalAttrs.src}/EDMarketConnector.py"
 
     runHook postInstall

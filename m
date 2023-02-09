From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_electron-fiddle:_0.31.0_=E2=86=92_0.32.1?=
Date: Thu, 09 Feb 2023 21:31:05 +0000
Message-ID: <215576.patch.e0191b576018@nixpkgs.nixlore.dev>
In-Reply-To: <215576@nixpkgs.nixlore.dev>
References: <215576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215576/commits/e0191b5760185cb2a3b88d0573259229ac57628d
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/tools/electron-fiddle/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/electron-fiddle/default.nix b/pkgs/development/tools/electron-fiddle/default.nix
index 5bfdb06600d0..fe4108840c50 100644
--- a/pkgs/development/tools/electron-fiddle/default.nix
+++ b/pkgs/development/tools/electron-fiddle/default.nix
@@ -1,5 +1,5 @@
 { buildFHSUserEnv
-, electron_20
+, electron_22
 , fetchFromGitHub
 , fetchYarnDeps
 , fixup_yarn_lock
@@ -14,21 +14,21 @@
 
 let
   pname = "electron-fiddle";
-  version = "0.31.0";
-  electron = electron_20;
+  version = "0.32.1";
+  electron = electron_22;
   nodejs = nodejs-16_x;
 
   src = fetchFromGitHub {
     owner = "electron";
     repo = "fiddle";
     rev = "v${version}";
-    hash = "sha256-GueLG+RYFHi3PVVxBTtpTHhfjygcQ6ZCbrp5n5I1gBM=";
+    hash = "sha256-k+cbg03mwvobyazIUqm+TO9OMYVFQICy4CtkUZmvkr8=";
   };
 
   inherit (nodejs.pkgs) yarn;
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-WVH1A0wtQl5nR1hvaL6mzm/7XBvo311FPKmsxB82e4U=";
+    hash = "sha256-3vM+YPIA3zeWBaEFXU5lFl+VaGmAY0Qdg4pSA6mIKl0=";
   };
 
   electronDummyMirror = "https://electron.invalid/";
@@ -89,12 +89,14 @@ in
 buildFHSUserEnv {
   name = "electron-fiddle";
   runScript = "${electron}/bin/electron ${unwrapped}/lib/electron-fiddle/resources/app.asar";
+
   extraInstallCommands = ''
     mkdir -p "$out/share/icons/hicolor/scalable/apps"
     ln -s "${unwrapped}/share/icons/hicolor/scalable/apps/electron-fiddle.svg" "$out/share/icons/hicolor/scalable/apps/"
     mkdir -p "$out/share/applications"
     cp "${desktopItem}/share/applications"/*.desktop "$out/share/applications/"
   '';
+
   targetPkgs = pkgs:
     with pkgs;
     map lib.getLib [

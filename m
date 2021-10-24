From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manuskript: Add a .desktop file
Date: Sun, 24 Oct 2021 05:04:15 +0000
Message-ID: <142710.patch.4fe974795d6a@nixpkgs.nixlore.dev>
In-Reply-To: <142710@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710/commits/4fe974795d6ab04428d6ef3e71cdd5e8f75130c8
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/manuskript/default.nix            | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
index 2ab89296fd01..2c27ff3b3723 100644
--- a/pkgs/applications/editors/manuskript/default.nix
+++ b/pkgs/applications/editors/manuskript/default.nix
@@ -1,4 +1,4 @@
-{ lib, zlib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
+{ lib, zlib, fetchFromGitHub, python3Packages, wrapQtAppsHook, makeDesktopItem }:
 
 python3Packages.buildPythonApplication rec {
   pname = "manuskript";
@@ -28,11 +28,22 @@ python3Packages.buildPythonApplication rec {
 
   buildPhase = "";
 
-  installPhase = ''
-    mkdir -p $out/share/${pname}
-    cp -av  bin/ i18n/ libs/ manuskript/ resources/ icons/ $out
-    cp -r sample-projects/ $out/share/${pname}
-  '';
+  installPhase = (
+    let
+      desktopItem = makeDesktopItem {
+        name = "Manuskript";
+        exec = "manuskript";
+        desktopName = "Manuskript";
+        genericName = "Manuskript";
+        categories = "Office;";
+      };
+    in
+      ''
+        mkdir -p $out/share/${pname}
+        cp -av  bin/ i18n/ libs/ manuskript/ resources/ icons/ $out
+        cp -a ${desktopItem}/share/applications $out/share
+        cp -r sample-projects/ $out/share/${pname}
+      '');
 
   postFixup = ''
     wrapQtApp $out/bin/manuskript

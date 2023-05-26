From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openrgb: format
Date: Fri, 26 May 2023 09:45:07 +0000
Message-ID: <234185.patch.cb4b1fee72e6@nixpkgs.nixlore.dev>
In-Reply-To: <234185@nixpkgs.nixlore.dev>
References: <234185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234185/commits/cb4b1fee72e6499f16c10034b96dca4f6d1dddb9
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openrgb/default.nix | 52 ++++++++++++++--------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
index bd1664e85ff5..88b1d65aca81 100644
--- a/pkgs/applications/misc/openrgb/default.nix
+++ b/pkgs/applications/misc/openrgb/default.nix
@@ -1,4 +1,18 @@
-{ lib, stdenv, fetchFromGitLab, qmake, wrapQtAppsHook, libusb1, hidapi, pkg-config, coreutils, mbedtls_2, qtbase, qttools, symlinkJoin, openrgb }:
+{ lib
+, stdenv
+, fetchFromGitLab
+, qmake
+, wrapQtAppsHook
+, libusb1
+, hidapi
+, pkg-config
+, coreutils
+, mbedtls_2
+, qtbase
+, qttools
+, symlinkJoin
+, openrgb
+}:
 
 stdenv.mkDerivation rec {
   pname = "openrgb";
@@ -26,23 +40,25 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.withPlugins = plugins:
-    let pluginsDir = symlinkJoin {
-      name = "openrgb-plugins";
-      paths = plugins;
-      # Remove all library version symlinks except one,
-      # or they will result in duplicates in the UI.
-      # We leave the one pointing to the actual library, usually the most
-      # qualified one (eg. libOpenRGBHardwareSyncPlugin.so.1.0.0).
-      postBuild = ''
-        for f in $out/lib/*; do
-          if [ "$(dirname $(readlink "$f"))" == "." ]; then
-            rm "$f"
-          fi
-        done
-      '';
-    };
-    in openrgb.overrideAttrs (old: {
-      qmakeFlags = old.qmakeFlags or [] ++ [
+    let
+      pluginsDir = symlinkJoin {
+        name = "openrgb-plugins";
+        paths = plugins;
+        # Remove all library version symlinks except one,
+        # or they will result in duplicates in the UI.
+        # We leave the one pointing to the actual library, usually the most
+        # qualified one (eg. libOpenRGBHardwareSyncPlugin.so.1.0.0).
+        postBuild = ''
+          for f in $out/lib/*; do
+            if [ "$(dirname $(readlink "$f"))" == "." ]; then
+              rm "$f"
+            fi
+          done
+        '';
+      };
+    in
+    openrgb.overrideAttrs (old: {
+      qmakeFlags = old.qmakeFlags or [ ] ++ [
         # Welcome to Escape Hell, we have backslashes
         ''DEFINES+=OPENRGB_EXTRA_PLUGIN_DIRECTORY=\\\""${lib.escape ["\\" "\"" " "] (toString pluginsDir)}/lib\\\""''
       ];

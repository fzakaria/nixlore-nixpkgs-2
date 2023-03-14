From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio: Formatting
Date: Tue, 14 Mar 2023 15:19:09 +0000
Message-ID: <221180.patch.773230fad94e@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180/commits/773230fad94e2bad36be727b26d3049c8332ce14
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format with nixpkgs-fmt and alphabetize.
---
 pkgs/games/factorio/default.nix | 110 +++++++++++++++++++-------------
 1 file changed, 67 insertions(+), 43 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 41dd9625adb8..5706c2228435 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -1,17 +1,33 @@
-{ lib, stdenv, fetchurl, makeWrapper, makeDesktopItem
-, alsa-lib, libpulseaudio, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL
-, libSM, libICE, libXext, factorio-utils
+{ lib
+, alsa-lib
+, factorio-utils
+, fetchurl
+, libGL
+, libICE
+, libSM
+, libX11
+, libXcursor
+, libXext
+, libXi
+, libXinerama
+, libXrandr
+, libpulseaudio
+, makeDesktopItem
+, makeWrapper
 , releaseType
-, mods ? []
+, stdenv
+
+, mods ? [ ]
 , mods-dat ? null
 , versionsJson ? ./versions.json
-, username ? "", token ? "" # get/reset token at https://factorio.com/profile
+, username ? ""
+, token ? "" # get/reset token at https://factorio.com/profile
 , experimental ? false # true means to always use the latest branch
 }:
 
 assert releaseType == "alpha"
-    || releaseType == "headless"
-    || releaseType == "demo";
+  || releaseType == "headless"
+  || releaseType == "demo";
 
 let
 
@@ -68,16 +84,17 @@ let
   actual = binDists.${stdenv.hostPlatform.system}.${releaseType}.${branch} or (throw "Factorio ${releaseType}-${branch} binaries for ${stdenv.hostPlatform.system} are not available for download.");
 
   makeBinDists = versions:
-    let f = path: name: value:
-      if builtins.isAttrs value then
-        if value ? "name" then
-          makeBinDist value
+    let
+      f = path: name: value:
+        if builtins.isAttrs value then
+          if value ? "name" then
+            makeBinDist value
+          else
+            builtins.mapAttrs (f (path ++ [ name ])) value
         else
-          builtins.mapAttrs (f (path ++ [ name ])) value
-      else
-        throw "expected attrset at ${toString path} - got ${toString value}";
+          throw "expected attrset at ${toString path} - got ${toString value}";
     in
-      builtins.mapAttrs (f []) versions;
+    builtins.mapAttrs (f [ ]) versions;
   makeBinDist = { name, version, tarDirectory, url, sha256, needsAuth }: {
     inherit version tarDirectory;
     src =
@@ -89,26 +106,29 @@ let
             inherit name url sha256;
             curlOptsList = [
               "--get"
-              "--data-urlencode" "username@username"
-              "--data-urlencode" "token@token"
+              "--data-urlencode"
+              "username@username"
+              "--data-urlencode"
+              "token@token"
             ];
           })
-          (_: { # This preHook hides the credentials from /proc
-                preHook =
-                  if username != "" && token != "" then ''
-                    echo -n "${username}" >username
-                    echo -n "${token}"    >token
-                  '' else ''
-                    # Deliberately failing since username/token was not provided, so we can't fetch.
-                    # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
-                    exit 1
-                  '';
-                failureHook = ''
-                  cat <<EOF
-                  ${helpMsg}
-                  EOF
-                '';
-              }));
+          (_: {
+            # This preHook hides the credentials from /proc
+            preHook =
+              if username != "" && token != "" then ''
+                echo -n "${username}" >username
+                echo -n "${token}"    >token
+              '' else ''
+                # Deliberately failing since username/token was not provided, so we can't fetch.
+                # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
+                exit 1
+              '';
+            failureHook = ''
+              cat <<EOF
+              ${helpMsg}
+              EOF
+            '';
+          }));
   };
 
   configBaseCfg = ''
@@ -149,9 +169,12 @@ let
         $out/bin/factorio
     '';
 
-    passthru.updateScript = if (username != "" && token != "") then [
-      ./update.py "--username=${username}" "--token=${token}"
-    ] else null;
+    passthru.updateScript =
+      if (username != "" && token != "") then [
+        ./update.py
+        "--username=${username}"
+        "--token=${token}"
+      ] else null;
 
     meta = {
       description = "A game in which you build and maintain factories";
@@ -184,16 +207,16 @@ let
 
       libPath = lib.makeLibraryPath [
         alsa-lib
-        libpulseaudio
+        libGL
+        libICE
+        libSM
         libX11
         libXcursor
+        libXext
+        libXi
         libXinerama
         libXrandr
-        libXi
-        libGL
-        libSM
-        libICE
-        libXext
+        libpulseaudio
       ];
 
       installPhase = base.installPhase + ''
@@ -244,4 +267,5 @@ let
     };
   };
 
-in stdenv.mkDerivation (releases.${releaseType})
+in
+stdenv.mkDerivation (releases.${releaseType})

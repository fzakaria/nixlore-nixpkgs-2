From: "purepani" <pani0028@umn.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/60] Added hashes for standard pianoteq installers and updated versions
Date: Fri, 23 Jun 2023 03:15:57 +0000
Message-ID: <239281.patch.fd5ec3c3aaaf@nixpkgs.nixlore.dev>
In-Reply-To: <239281@nixpkgs.nixlore.dev>
References: <239281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239281/commits/fd5ec3c3aaafeccfbd964a51caa2390d82db3a0e
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianoteq/default.nix | 133 ++++++++++++++-----
 1 file changed, 102 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index e528cc8ade8d..5b98b1c07e59 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -1,8 +1,31 @@
-{ lib, stdenv, curl, jq, htmlq, xorg, alsa-lib, freetype, p7zip, autoPatchelfHook, writeShellScript, zlib, libjack2, makeWrapper }:
-let
+{
+  lib,
+  stdenv,
+  curl,
+  jq,
+  htmlq,
+  xorg,
+  alsa-lib,
+  freetype,
+  p7zip,
+  autoPatchelfHook,
+  writeShellScript,
+  zlib,
+  libjack2,
+  makeWrapper,
+}: let
   versionForFile = v: builtins.replaceStrings ["."] [""] v;
 
-  mkPianoteq = { name, src, version, archdir ? if (stdenv.hostPlatform.system == "aarch64-linux") then "arm-64bit" else "x86-64bit", ... }:
+  mkPianoteq = {
+    name,
+    src,
+    version,
+    archdir ?
+      if (stdenv.hostPlatform.system == "aarch64-linux")
+      then "arm-64bit"
+      else "x86-64bit",
+    ...
+  }:
     stdenv.mkDerivation rec {
       inherit src version;
 
@@ -19,10 +42,10 @@ let
 
       buildInputs = [
         stdenv.cc.cc.lib
-        xorg.libX11      # libX11.so.6
-        xorg.libXext     # libXext.so.6
-        alsa-lib          # libasound.so.2
-        freetype         # libfreetype.so.6
+        xorg.libX11 # libX11.so.6
+        xorg.libXext # libXext.so.6
+        alsa-lib # libasound.so.2
+        freetype # libfreetype.so.6
       ];
 
       installPhase = ''
@@ -31,14 +54,15 @@ let
         for f in $out/bin/Pianoteq*; do
           if [ -x "$f" ] && [ -f "$f" ]; then
             wrapProgram "$f" --prefix LD_LIBRARY_PATH : ${
-              lib.makeLibraryPath (buildInputs ++ [
-                xorg.libXcursor
-                xorg.libXinerama
-                xorg.libXrandr
-                libjack2
-                zlib
-              ])
-            }
+          lib.makeLibraryPath (buildInputs
+            ++ [
+              xorg.libXcursor
+              xorg.libXinerama
+              xorg.libXrandr
+              libjack2
+              zlib
+            ])
+        }
           fi
         done
       '';
@@ -47,12 +71,17 @@ let
         homepage = "https://www.modartt.com/pianoteq";
         description = "Software synthesizer that features real-time MIDI-control of digital physically modeled pianos and related instruments";
         license = licenses.unfree;
-        platforms = [ "x86_64-linux" "aarch64-linux" ];
-        maintainers = [ maintainers.mausch ];
+        platforms = ["x86_64-linux" "aarch64-linux"];
+        maintainers = [maintainers.mausch];
       };
     };
 
-  fetchWithCurlScript = { name, sha256, script, impureEnvVars ? [] }:
+  fetchWithCurlScript = {
+    name,
+    sha256,
+    script,
+    impureEnvVars ? [],
+  }:
     stdenv.mkDerivation {
       inherit name;
       builder = writeShellScript "builder.sh" ''
@@ -79,17 +108,23 @@ let
         ${script}
 
       '';
-      nativeBuildInputs = [ curl ];
+      nativeBuildInputs = [curl];
       outputHashAlgo = "sha256";
       outputHash = sha256;
 
-      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ impureEnvVars ++ [
-        # This variable allows the user to pass additional options to curl
-        "NIX_CURL_FLAGS"
-      ];
+      impureEnvVars =
+        lib.fetchers.proxyImpureEnvVars
+        ++ impureEnvVars
+        ++ [
+          # This variable allows the user to pass additional options to curl
+          "NIX_CURL_FLAGS"
+        ];
     };
 
-  fetchPianoteqTrial = { name, sha256 }:
+  fetchPianoteqTrial = {
+    name,
+    sha256,
+  }:
     fetchWithCurlScript {
       inherit name sha256;
       script = ''
@@ -122,11 +157,14 @@ let
       '';
     };
 
-  fetchPianoteqWithLogin = { name, sha256 }:
+  fetchPianoteqWithLogin = {
+    name,
+    sha256,
+  }:
     fetchWithCurlScript {
       inherit name sha256;
 
-      impureEnvVars = [ "NIX_MODARTT_USERNAME" "NIX_MODARTT_PASSWORD" ];
+      impureEnvVars = ["NIX_MODARTT_USERNAME" "NIX_MODARTT_PASSWORD"];
 
       script = ''
         if [ -z "''${NIX_MODARTT_USERNAME}" -o -z "''${NIX_MODARTT_PASSWORD}" ]; then
@@ -163,12 +201,11 @@ let
         "''${curl[@]}" --progress-bar --cookie cookies -o $out "$url"
       '';
     };
-
 in {
   # TODO currently can't install more than one because `lame` clashes
   stage-trial = mkPianoteq rec {
     name = "stage-trial";
-    version = "8.0.8";
+    version = "8.1.1";
     src = fetchPianoteqTrial {
       name = "pianoteq_stage_linux_trial_v${versionForFile version}.7z";
       sha256 = "sha256-dp0bTzzh4aQ2KQ3z9zk+3meKQY4YRYQ86rccHd3+hAQ=";
@@ -176,16 +213,19 @@ in {
   };
   standard-trial = mkPianoteq rec {
     name = "standard-trial";
-    version = "8.0.8";
+    version = "8.1.1";
     src = fetchPianoteqTrial {
       name = "pianoteq_linux_trial_v${versionForFile version}.7z";
-      sha256 = "sha256-LSrnrjkEhsX9TirUUFs9tNqH2A3cTt3I7YTfcTT6EP8=";
+      sha256 = "sha256-pL4tJMV8OTVLT4fwABcImWO+iaVe9gCdDN3rbkL+noc=";
     };
   };
   stage-6 = mkPianoteq rec {
     name = "stage-6";
     version = "6.7.3";
-    archdir = if (stdenv.hostPlatform.system == "aarch64-linux") then throw "Pianoteq stage-6 is not supported on aarch64-linux" else "amd64";
+    archdir =
+      if (stdenv.hostPlatform.system == "aarch64-linux")
+      then throw "Pianoteq stage-6 is not supported on aarch64-linux"
+      else "amd64";
     src = fetchPianoteqWithLogin {
       name = "pianoteq_stage_linux_v${versionForFile version}.7z";
       sha256 = "0jy0hkdynhwv0zhrqkby0hdphgmcc09wxmy74rhg9afm1pzl91jy";
@@ -199,5 +239,36 @@ in {
       sha256 = "05w7sv9v38r6ljz9xai816w5z2qqwx88hcfjm241fvgbs54125hx";
     };
   };
+
+  standard-6 = mkPianoteq rec {
+    name = "standard-6";
+    version = "6.7.3";
+    archdir =
+      if (stdenv.hostPlatform.system == "aarch64-linux")
+      then throw "Pianoteq standard-6 is not supported on aarch64-linux"
+      else "amd64";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "u6ZNpmHFVOk+r+6Q8OURSfAi41cxMoDvaEXrTtHEAVY=";
+    };
+  };
+
+  standard-7 = mkPianoteq rec {
+    name = "standard-7";
+    version = "7.5.4";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "TA9CiuT21fQedlMUGz7bNNxYun5ArmRjvIxjOGqXDCs=";
+    };
+  };
+
+  standard-8 = mkPianoteq rec {
+    name = "standard-8";
+    version = "8.1.1";
+    src = fetchPianoteqWithLogin {
+      name = "pianoteq_linux_v${versionForFile version}.7z";
+      sha256 = "vWvo+ctJ0yN6XeJZZVhA3Ul9eWJWAh7Qo54w0TpOiVw=";
+    };
+  };
   # TODO other paid binaries, I don't own that so I don't know their hash.
 }

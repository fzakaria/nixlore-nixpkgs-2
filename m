From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/78] flutter.buildFlutterApplication: Allow overriding configuration attributes
Date: Sun, 13 Nov 2022 13:26:27 +0000
Message-ID: <201027.patch.329c494d0c9e@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/329c494d0c9e5983da84d5230a00c325b932f79c
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows thing like `flutterBuildFlags` and `runtimeDependencies` to be overridden with `overrideAttrs`.

Attributes that affect dependency retrieval cannot be overridden.
---
 pkgs/build-support/flutter/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 152b2dd888cc..932306e86d1b 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -30,8 +30,11 @@ let
     inherit pubGetScript vendorHash pubspecLockFile;
     buildDrvArgs = args;
   };
-  self =
-(self: llvmPackages_13.stdenv.mkDerivation (args // {
+
+in
+llvmPackages_13.stdenv.mkDerivation (finalAttrs: args // {
+  inherit flutterBuildFlags runtimeDependencies;
+
   outputs = [ "out" "debug" ];
 
   nativeBuildInputs = [
@@ -54,7 +57,7 @@ let
     mkdir -p build/flutter_assets/fonts
 
     flutter packages get --offline -v
-    flutter build linux -v --release --split-debug-info="$debug" ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") flutterBuildFlags)}
+    flutter build linux -v --release --split-debug-info="$debug" ${builtins.concatStringsSep " " (map (flag: "\"${flag}\"") finalAttrs.flutterBuildFlags)}
 
     runHook postBuild
   '';
@@ -98,11 +101,9 @@ let
     # which is not what application authors expect.
     for f in "$out"/bin/*; do
       wrapProgram "$f" \
-        --suffix LD_LIBRARY_PATH : '${lib.makeLibraryPath runtimeDependencies}'
+        --suffix LD_LIBRARY_PATH : '${lib.makeLibraryPath finalAttrs.runtimeDependencies}'
     done
 
     ${postFixup}
   '';
-})) self;
-in
-  self
+})

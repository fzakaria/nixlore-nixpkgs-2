From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update formatting based on code review feedback
Date: Sun, 28 Aug 2022 16:33:35 +0000
Message-ID: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655/commits/aacd726dc8c44df4f5350d722b465088205a24d9
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/move/move-cli/default.nix           | 34 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
index cad97f841432..c61368abca38 100644
--- a/pkgs/development/tools/move/move-cli/default.nix
+++ b/pkgs/development/tools/move/move-cli/default.nix
@@ -17,7 +17,7 @@
 , boogie
 , dotnet-sdk
 , callPackage
-, wrapWithMoveProverDeps
+, move-wrapWithMoveProverDeps
 }:
 
 let
@@ -29,13 +29,8 @@ let
 
   common = { buildFeatures ? [ ] }:
     let
-      # Default to not running tests.
-      # Tests do not pass with the `address20` or `address32` features enabled, since
-      # expected outputs were generated with no features. (16 byte addresses)
-      # We should run tests on `move-cli` with no features enabled.
-      doCheck = (builtins.length buildFeatures) == 0;
       package = rustPlatform.buildRustPackage rec {
-        inherit buildFeatures doCheck;
+        inherit buildFeatures;
 
         pname = "move";
         version = "unstable-2022-08-28";
@@ -49,22 +44,23 @@ let
         cargoSha256 = "sha256-BTbChMtwSD5GIHLXUaEMlk3PMMh7jgR9yWk2W4J4El8=";
 
         nativeBuildInputs = [ pkg-config ];
-        buildInputs = [ openssl zlib git ] ++ (lib.optionals stdenv.isDarwin ([
+        buildInputs = [ openssl zlib git ]
+          ++ lib.optionals stdenv.isDarwin ([
           IOKit
           Security
           CoreFoundation
           AppKit
-        ] ++ (lib.optionals stdenv.isAarch64 [ System ])))
-          ++ (lib.optionals installProver [
+        ] ++ lib.optionals stdenv.isAarch64 [ System ])
+          ++ lib.optionals installProver [
           z3
           icu
           boogie
           dotnet-sdk
-        ]);
+        ];
 
         # Set $MOVE_HOME to $TMPDIR to prevent tests from writing to the home directory.
         preCheck = ''
-          export MOVE_HOME=$TMPDIR
+          export MOVE_HOME=$TMPDIR/.move
           ${lib.optionalString installProver ''
             export BOOGIE_EXE=${boogie}/bin/boogie
             export Z3_EXE=${z3}/bin/z3
@@ -85,11 +81,17 @@ let
           "evm-exec-utils"
           "--exclude"
           "move-to-yul"
-        ] ++ (lib.optionals (!installProver) [
+        ] ++ lib.optionals (!installProver) [
           "--exclude"
           "move-prover"
-        ]);
-        cargoCheckFlags = lib.optionals (!installProver) [
+        ];
+
+        # Tests do not pass with the `address20` or `address32` features enabled, since
+        # expected outputs were generated with no features. (16 byte addresses)
+        # We should run tests on `move-cli` with no features enabled.
+        checkFeatures = [ ];
+
+        checkFlags = lib.optionals (!installProver) [
           "--skip"
           "prove"
         ];
@@ -109,7 +111,7 @@ let
         };
       };
     in
-    wrapWithMoveProverDeps {
+    move-wrapWithMoveProverDeps {
       inherit package;
       bin = "move";
     };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a32c3852699..cdf97b0473a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24550,7 +24550,7 @@ with pkgs;
 
   moq = callPackage ../development/tools/moq { };
 
-  wrapWithMoveProverDeps = callPackage ../development/tools/move/wrapWithMoveProverDeps.nix { };
+  move-wrapWithMoveProverDeps = callPackage ../development/tools/move/wrapWithMoveProverDeps.nix { };
   inherit (callPackages ../development/tools/move/move-cli {
     inherit (darwin.apple_sdk.frameworks) IOKit Security CoreFoundation AppKit System;
   }) move-cli move-cli-address20 move-cli-address32;

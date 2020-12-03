From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: support multiple `cargo` invocations
Date: Thu, 03 Dec 2020 20:32:23 +0000
Message-ID: <105825.patch.8d87be171e41@nixpkgs.nixlore.dev>
In-Reply-To: <105825@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825/commits/8d87be171e413ffa5a71c0f64cd23a479c818e40
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change allows calling `cargo build` multiple times with distinct
flags. Please see the doc changes for more details.
---
 doc/languages-frameworks/rust.section.md | 21 +++++++++++++++
 pkgs/build-support/rust/default.nix      | 34 +++++++++++++++++-------
 2 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 8f6db28ab4d6..084b67ecffc4 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -237,6 +237,27 @@ rustPlatform.buildRustPackage rec {
 }
 ```
 
+### Running `cargo build` multiple times with different build flags
+Using the `cargoBuildFlagsMultiple` attribute it's possible to run `cargo build` several times in the `buildPhase`.
+The argument takes a list of lists of strings. Each list of strings (2) represents the additional arguments passed to a distinct `cargo build` invocation.
+Every invocation still respects the `cargoBuildFlags` attribute. This effectively allows passing unique flags to each crate while also defining common flags.
+
+The following example shows how to build different crates that live in the same workspace:
+
+```nix
+buildRustPackage {
+    (...)
+
+    cargoBuildFlags = [ "--no-default-features" ]
+
+    cargoBuildFlagsMultiple = [
+      [ "--manifest-path=crates/a/Cargo.toml" "--features=a" ]
+      [ "--manifest-path=crates/b/Cargo.toml" "--features=b"]
+    ];
+
+    (...)
+```
+
 ## Compiling Rust crates using Nix instead of Cargo
 
 ### Simple operation
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index dc86a7dc581f..9dba130b149a 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -35,6 +35,7 @@
 , cargoUpdateHook ? ""
 , cargoDepsHook ? ""
 , cargoBuildFlags ? []
+, cargoBuildFlagsMultiple ? []
 , buildType ? "release"
 , meta ? {}
 , target ? rust.toRustTargetSpec stdenv.hostPlatform
@@ -206,21 +207,34 @@ stdenv.mkDerivation ((removeAttrs args ["depsExtraArgs"]) // lib.optionalAttrs u
     runHook postConfigure
   '';
 
-  buildPhase = with builtins; args.buildPhase or ''
+  buildPhase = with builtins; let
+    mkCargoBuildCmd = buildFlags: ''
+      env \
+        "CC_${rust.toRustTarget stdenv.buildPlatform}"="${ccForBuild}" \
+        "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
+        "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
+        "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
+      cargo build -j $NIX_BUILD_CORES \
+        ${lib.optionalString (buildType == "release") "--release"} \
+        --target ${target} \
+        --frozen ${concatStringsSep " " buildFlags}
+    '';
+  in args.buildPhase or ''
     ${lib.optionalString (buildAndTestSubdir != null) "pushd ${buildAndTestSubdir}"}
     runHook preBuild
 
     (
     set -x
-    env \
-      "CC_${rust.toRustTarget stdenv.buildPlatform}"="${ccForBuild}" \
-      "CXX_${rust.toRustTarget stdenv.buildPlatform}"="${cxxForBuild}" \
-      "CC_${rust.toRustTarget stdenv.hostPlatform}"="${ccForHost}" \
-      "CXX_${rust.toRustTarget stdenv.hostPlatform}"="${cxxForHost}" \
-      cargo build -j $NIX_BUILD_CORES \
-        ${lib.optionalString (buildType == "release") "--release"} \
-        --target ${target} \
-        --frozen ${concatStringsSep " " cargoBuildFlags}
+    ${if (builtins.length cargoBuildFlagsMultiple == 0) then (
+        mkCargoBuildCmd cargoBuildFlags
+      ) else (
+        builtins.concatStringsSep "\n" (
+          lib.lists.foldl (commands: additionalBuildFlags:
+            commands ++ [ (mkCargoBuildCmd (cargoBuildFlags ++ additionalBuildFlags)) ]
+          ) [] cargoBuildFlagsMultiple
+        )
+      )
+    }
     )
 
     runHook postBuild

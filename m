From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] makeRustPlatform: allow customizations via extend
Date: Wed, 14 Dec 2022 17:56:37 +0000
Message-ID: <206109.patch.5f46887eaca6@nixpkgs.nixlore.dev>
In-Reply-To: <206109@nixpkgs.nixlore.dev>
References: <206109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206109/commits/5f46887eaca64f3984b7867ce365706985421922
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/rust/make-rust-platform.nix     | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index eaf558bdbd81..9a2908ee0b02 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -1,37 +1,42 @@
-{ buildPackages, callPackage, stdenv, runCommand }@prev:
+{ lib, buildPackages, callPackage, stdenv, runCommand }@prev:
 
 { rustc, cargo, stdenv ? prev.stdenv, ... }:
 
-rec {
+lib.makeExtensible (self: {
   rust = {
     inherit rustc cargo;
   };
 
   fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
     git = buildPackages.gitMinimal;
-    inherit cargo;
+    inherit (self.rust) cargo;
   };
 
   buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
     git = buildPackages.gitMinimal;
-    inherit stdenv cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
-      fetchCargoTarball importCargoLock rustc;
+    inherit stdenv;
+    inherit (self.rust) rustc;
+    inherit (self) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
+      fetchCargoTarball importCargoLock;
   };
 
   importCargoLock = buildPackages.callPackage ../../../build-support/rust/import-cargo-lock.nix {
-    inherit cargo;
+    inherit (self.rust) cargo;
   };
 
   rustcSrc = callPackage ./rust-src.nix {
-    inherit runCommand rustc;
+    inherit runCommand;
+    inherit (self.rust) rustc;
   };
 
   rustLibSrc = callPackage ./rust-lib-src.nix {
-    inherit runCommand rustc;
+    inherit runCommand;
+    inherit (self.rust) rustc;
   };
 
   # Hooks
   inherit (callPackage ../../../build-support/rust/hooks {
-    inherit stdenv cargo rustc;
+    inherit stdenv;
+    inherit (self.rust) cargo rustc;
   }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
-}
+})

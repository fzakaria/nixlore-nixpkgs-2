From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] revert 'buildRustPackage: minimally invasive way to fix overriding cargoSha256'
Date: Mon, 27 Jun 2022 22:42:38 +0000
Message-ID: <179392.patch.f93637c9b5de@nixpkgs.nixlore.dev>
In-Reply-To: <179392@nixpkgs.nixlore.dev>
References: <179392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179392/commits/f93637c9b5dec14ed0e3934540e7999dc5d71ed3
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will convert the whole file to use finalAttrs
---
 .../rust/build-rust-package/default.nix       | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b2342296456d..95b6f357e56a 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -58,18 +58,17 @@ assert buildType == "release" || buildType == "debug";
 
 let
 
-  cargoDeps = finalAttrs:
+  cargoDeps =
     if cargoVendorDir != null then null
     else if cargoLock != null then importCargoLock cargoLock
     else fetchCargoTarball ({
-      inherit (finalAttrs) src;
-      inherit srcs sourceRoot unpackPhase cargoUpdateHook;
+      inherit src srcs sourceRoot unpackPhase cargoUpdateHook;
       name = cargoDepsName;
       patches = cargoPatches;
-    } // lib.optionalAttrs (finalAttrs ? cargoHash) {
-      hash = finalAttrs.cargoHash;
-    } // lib.optionalAttrs (finalAttrs ? cargoSha256) {
-      sha256 = finalAttrs.cargoSha256;
+    } // lib.optionalAttrs (args ? cargoHash) {
+      hash = args.cargoHash;
+    } // lib.optionalAttrs (args ? cargoSha256) {
+      sha256 = args.cargoSha256;
     } // depsExtraArgs);
 
   # If we have a cargoSha256 fixed-output derivation, validate it at build time
@@ -98,11 +97,10 @@ in
 # See https://os.phil-opp.com/testing/ for more information.
 assert useSysroot -> !(args.doCheck or true);
 
-stdenv.mkDerivation (finalAttrs: ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
+stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
   RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
 } // {
-  inherit buildAndTestSubdir;
-  cargoDeps = cargoDeps finalAttrs;
+  inherit buildAndTestSubdir cargoDeps;
 
   cargoBuildType = buildType;
 
@@ -152,10 +150,10 @@ stdenv.mkDerivation (finalAttrs: ((removeAttrs args [ "depsExtraArgs" "cargoUpda
 
   strictDeps = true;
 
-  passthru = { cargoDeps = cargoDeps finalAttrs; } // (args.passthru or {});
+  passthru = { inherit cargoDeps; } // (args.passthru or {});
 
   meta = {
     # default to Rust's platforms
     platforms = rustc.meta.platforms;
   } // meta;
-}))
+})

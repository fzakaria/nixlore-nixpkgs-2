From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildRustPackage: minimally invasive way to fix overriding cargoSha256
Date: Mon, 27 Jun 2022 22:42:37 +0000
Message-ID: <179392.patch.2539c7df614b@nixpkgs.nixlore.dev>
In-Reply-To: <179392@nixpkgs.nixlore.dev>
References: <179392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179392/commits/2539c7df614b00c9dbe25e2afbc02cf0d1987b01
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix       | 22 ++++++++++---------
 pkgs/top-level/all-packages.nix               | 18 +++++++++++++++
 2 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 95b6f357e56a..b2342296456d 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -58,17 +58,18 @@ assert buildType == "release" || buildType == "debug";
 
 let
 
-  cargoDeps =
+  cargoDeps = finalAttrs:
     if cargoVendorDir != null then null
     else if cargoLock != null then importCargoLock cargoLock
     else fetchCargoTarball ({
-      inherit src srcs sourceRoot unpackPhase cargoUpdateHook;
+      inherit (finalAttrs) src;
+      inherit srcs sourceRoot unpackPhase cargoUpdateHook;
       name = cargoDepsName;
       patches = cargoPatches;
-    } // lib.optionalAttrs (args ? cargoHash) {
-      hash = args.cargoHash;
-    } // lib.optionalAttrs (args ? cargoSha256) {
-      sha256 = args.cargoSha256;
+    } // lib.optionalAttrs (finalAttrs ? cargoHash) {
+      hash = finalAttrs.cargoHash;
+    } // lib.optionalAttrs (finalAttrs ? cargoSha256) {
+      sha256 = finalAttrs.cargoSha256;
     } // depsExtraArgs);
 
   # If we have a cargoSha256 fixed-output derivation, validate it at build time
@@ -97,10 +98,11 @@ in
 # See https://os.phil-opp.com/testing/ for more information.
 assert useSysroot -> !(args.doCheck or true);
 
-stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
+stdenv.mkDerivation (finalAttrs: ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "cargoLock" ]) // lib.optionalAttrs useSysroot {
   RUSTFLAGS = "--sysroot ${sysroot} " + (args.RUSTFLAGS or "");
 } // {
-  inherit buildAndTestSubdir cargoDeps;
+  inherit buildAndTestSubdir;
+  cargoDeps = cargoDeps finalAttrs;
 
   cargoBuildType = buildType;
 
@@ -150,10 +152,10 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   strictDeps = true;
 
-  passthru = { inherit cargoDeps; } // (args.passthru or {});
+  passthru = { cargoDeps = cargoDeps finalAttrs; } // (args.passthru or {});
 
   meta = {
     # default to Rust's platforms
     platforms = rustc.meta.platforms;
   } // meta;
-})
+}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c31c566a76b3..86a0d9eded14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -394,6 +394,24 @@ with pkgs;
 
   deadnix = callPackage ../development/tools/deadnix { };
 
+  deadnix1 = (deadnix.overrideAttrs (finalAttrs: previousAttrs: {
+    version = finalAttrs.src.rev;
+    src = fetchFromGitHub {
+      owner = "astro";
+      repo = "deadnix";
+      rev = "83c42cc64d190ecb72f5929eab0f64fe88e25dc4";
+      sha256 = "sha256-npyHYIJW7HyGIFpCZZK+t5JM/v2LsyFhAGJxX1DXO7E=";
+    };
+
+    cargoSha256 = "sha256-kZ4Bd0ba63QBHLAy7WwaR6KCZ3RwuPgp3h8+PKF9LQQ=";
+    # no longer necessary to override cargoDeps
+    #cargoDeps = previousAttrs.cargoDeps.overrideAttrs (lib.const {
+    #  name = "deadnix-vendor.tar.gz";
+    #  inherit (finalAttrs) src;
+    #  outputHash = "sha256-9U8cZ8+oa9n1kP3WgYSpk9deC3zBECH/YSTNA9e4jsc=";
+    #});
+  }));
+
   dsq = callPackage ../tools/misc/dsq { buildGoModule = buildGo118Module; };
 
   each = callPackage ../tools/text/each { };

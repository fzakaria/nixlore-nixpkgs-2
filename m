From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] avoid exposing any new attrs in build-support/rust/build-rust-package
Date: Mon, 22 Aug 2022 09:08:57 +0000
Message-ID: <187838.patch.d70a3f03ee62@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838/commits/d70a3f03ee62b12ac46e7943381e6552efc3c72b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in

  https://github.com/NixOS/nixpkgs/pull/187838#discussion_r1044230627
---
 .../rust/build-rust-package/default.nix         | 12 ++++++------
 pkgs/build-support/rust/hooks/default.nix       | 17 ++---------------
 .../compilers/rust/make-rust-platform.nix       |  4 ++--
 3 files changed, 10 insertions(+), 23 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index b6e9af7232dd..d4227686f94c 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -7,7 +7,6 @@
 , cacert
 , git
 , cargoBuildHook
-, cargoBuildHookOffline
 , cargoCheckHook
 , cargoInstallHook
 , cargoNextestHook
@@ -46,6 +45,11 @@
 , depsExtraArgs ? {}
 , cargoPurityFlag ? "--frozen"
 
+# You must use "--offline" instead of "--frozen" if `Cargo.lock` is
+# valid-but-outdated, for example when adding a `[patch]` stanza to
+# `Cargo.toml` without regenerating `Cargo.lock`.
+, cargoPurityFlag ? "--frozen"
+
 # Toggles whether a custom sysroot is created when the target is a .json file.
 , __internal_dontAddSysroot ? false
 
@@ -120,11 +124,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
   nativeBuildInputs = nativeBuildInputs ++ [
     cacert
     git
-    cargoBuildHook
-    ({ "--frozen"  = cargoBuildHook;
-       "--offline" = cargoBuildHookOffline;
-    }.${cargoPurityFlag}
-      or (throw "unrecognized cargoPurityFlag \"${cargoPurityFlag}\""))
+    (cargoBuildHook.override { inherit cargoPurityFlag; })
     (if useNextest then cargoNextestHook else cargoCheckHook)
     cargoInstallHook
     cargoSetupHook
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index bd6ad4277ac1..6afabcc4b4b2 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -27,7 +27,8 @@ let
   rustBuildPlatform = rust.toRustTarget stdenv.buildPlatform;
   rustTargetPlatform = rust.toRustTarget stdenv.hostPlatform;
   rustTargetPlatformSpec = rust.toRustTargetSpec stdenv.hostPlatform;
-  cargoBuildHookFlexible = { cargoPurityFlag }: callPackage ({ }:
+in {
+  cargoBuildHook = callPackage ({ cargoPurityFlag ? "--frozen" }:
     makeSetupHook {
       name = "cargo-build-hook.sh";
       deps = [ cargo ];
@@ -36,20 +37,6 @@ let
           rustBuildPlatform rustTargetPlatform rustTargetPlatformSpec;
       };
     } ./cargo-build-hook.sh) {};
-in {
-
-  # "requires that the Cargo.lock file is up-to-date. If the lock file
-  # is missing, or it needs to be updated, Cargo will exit with an
-  # error. The --frozen flag also prevents Cargo from attempting to
-  # access the network to determine if it is out-of-date."
-  cargoBuildHook = cargoBuildHookFlexible { cargoPurityFlag = "--frozen"; };
-
-  # "Prevents Cargo from accessing the network for any reason.  Beware
-  # that this may result in different dependency resolution than
-  # online mode. Cargo will restrict itself to crates that are
-  # downloaded locally, even if there might be a newer version as
-  # indicated in the local copy of the index."
-  cargoBuildHookOffline = cargoBuildHookFlexible { cargoPurityFlag = "--offline"; };
 
   cargoCheckHook = callPackage ({ }:
     makeSetupHook {
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index ad4ea4f9f191..f61ba57d7b95 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -14,7 +14,7 @@ rec {
 
   buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
     git = buildPackages.gitMinimal;
-    inherit stdenv cargoBuildHook cargoBuildHookOffline cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
+    inherit stdenv cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
       fetchCargoTarball importCargoLock rustc;
   };
 
@@ -31,5 +31,5 @@ rec {
   # Hooks
   inherit (callPackage ../../../build-support/rust/hooks {
     inherit stdenv cargo rustc;
-  }) cargoBuildHook cargoBuildHookOffline cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
+  }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }

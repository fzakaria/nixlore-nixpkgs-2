From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-support/rust: add cargoPurityFlag parameter
Date: Mon, 22 Aug 2022 09:08:56 +0000
Message-ID: <187838.patch.57c707bc4629@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838/commits/57c707bc4629f43e9eb8c8d20527dcf8988864b5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo-driven builds within a Rust derivation must not access the
network.  Cargo offers two different flags to achieve this:

* `--frozen`, which we currently use.
* `--offline`, which is less picky about the `Cargo.lock` file.

Both of these prevent access to the network.  However, adding a
`[patch]` section to your `Cargo.toml` will cause `cargo build
--frozen` to fail, whereas `cargo build --offline` will still succeed.

In order for nixpkgs users to be able to take advantage of Cargo
`[patch]` stanzas, we need to provide a way for them to requrest
`--offline` be used instead of `--frozen`.  This commit adds a
`cargoPurityFlag` parameter which does that.

Simply changing `--frozen` to `--offline` across the board seemed too
risky to me.  The Cargo manual has the following warning:

> Beware that this may result in different dependency resolution than
> online mode. Cargo will restrict itself to crates that are
> downloaded locally, even if there might be a newer version as
> indicated in the local copy of the index.

https://doc.rust-lang.org/cargo/commands/cargo-build.html?highlight=frozen#manifest-options

https://doc.rust-lang.org/cargo/reference/overriding-dependencies.html#the-patch-section
---
 .../rust/build-rust-package/default.nix       |  6 ++++++
 .../rust/hooks/cargo-build-hook.sh            |  2 +-
 pkgs/build-support/rust/hooks/default.nix     | 19 ++++++++++++++++---
 .../compilers/rust/make-rust-platform.nix     |  4 ++--
 4 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 679e10a3442e..b6e9af7232dd 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -7,6 +7,7 @@
 , cacert
 , git
 , cargoBuildHook
+, cargoBuildHookOffline
 , cargoCheckHook
 , cargoInstallHook
 , cargoNextestHook
@@ -43,6 +44,7 @@
 , checkFeatures ? buildFeatures
 , useNextest ? false
 , depsExtraArgs ? {}
+, cargoPurityFlag ? "--frozen"
 
 # Toggles whether a custom sysroot is created when the target is a .json file.
 , __internal_dontAddSysroot ? false
@@ -119,6 +121,10 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
     cacert
     git
     cargoBuildHook
+    ({ "--frozen"  = cargoBuildHook;
+       "--offline" = cargoBuildHookOffline;
+    }.${cargoPurityFlag}
+      or (throw "unrecognized cargoPurityFlag \"${cargoPurityFlag}\""))
     (if useNextest then cargoNextestHook else cargoCheckHook)
     cargoInstallHook
     cargoSetupHook
diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 7503fae4cd7f..29c6feb908ef 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -33,7 +33,7 @@ cargoBuildHook() {
       "CXX_@rustTargetPlatform@=@cxxForHost@" \
       cargo build -j $NIX_BUILD_CORES \
         --target @rustTargetPlatformSpec@ \
-        --frozen \
+        @cargoPurityFlag@ \
         ${cargoBuildProfileFlag} \
         ${cargoBuildNoDefaultFeaturesFlag} \
         ${cargoBuildFeaturesFlag} \
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index b9bbac371985..bd6ad4277ac1 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -27,16 +27,29 @@ let
   rustBuildPlatform = rust.toRustTarget stdenv.buildPlatform;
   rustTargetPlatform = rust.toRustTarget stdenv.hostPlatform;
   rustTargetPlatformSpec = rust.toRustTargetSpec stdenv.hostPlatform;
-in {
-  cargoBuildHook = callPackage ({ }:
+  cargoBuildHookFlexible = { cargoPurityFlag }: callPackage ({ }:
     makeSetupHook {
       name = "cargo-build-hook.sh";
       deps = [ cargo ];
       substitutions = {
-        inherit ccForBuild ccForHost cxxForBuild cxxForHost
+        inherit ccForBuild ccForHost cxxForBuild cxxForHost cargoPurityFlag
           rustBuildPlatform rustTargetPlatform rustTargetPlatformSpec;
       };
     } ./cargo-build-hook.sh) {};
+in {
+
+  # "requires that the Cargo.lock file is up-to-date. If the lock file
+  # is missing, or it needs to be updated, Cargo will exit with an
+  # error. The --frozen flag also prevents Cargo from attempting to
+  # access the network to determine if it is out-of-date."
+  cargoBuildHook = cargoBuildHookFlexible { cargoPurityFlag = "--frozen"; };
+
+  # "Prevents Cargo from accessing the network for any reason.  Beware
+  # that this may result in different dependency resolution than
+  # online mode. Cargo will restrict itself to crates that are
+  # downloaded locally, even if there might be a newer version as
+  # indicated in the local copy of the index."
+  cargoBuildHookOffline = cargoBuildHookFlexible { cargoPurityFlag = "--offline"; };
 
   cargoCheckHook = callPackage ({ }:
     makeSetupHook {
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index f61ba57d7b95..ad4ea4f9f191 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -14,7 +14,7 @@ rec {
 
   buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
     git = buildPackages.gitMinimal;
-    inherit stdenv cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
+    inherit stdenv cargoBuildHook cargoBuildHookOffline cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook
       fetchCargoTarball importCargoLock rustc;
   };
 
@@ -31,5 +31,5 @@ rec {
   # Hooks
   inherit (callPackage ../../../build-support/rust/hooks {
     inherit stdenv cargo rustc;
-  }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
+  }) cargoBuildHook cargoBuildHookOffline cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }

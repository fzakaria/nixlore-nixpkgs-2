From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pkg-config: set pkg-config-rs-compatible env vars
Date: Sat, 29 Oct 2022 06:58:18 +0000
Message-ID: <198410.patch.4efa7c2d854d@nixpkgs.nixlore.dev>
In-Reply-To: <198410@nixpkgs.nixlore.dev>
References: <198410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198410/commits/4efa7c2d854d70f285f0d8c3f457481e76deeac6
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By moving this from the rustc derivation, the necessary environment
variables will also be set for other Rust packages that need them,
like cargo.
---
 pkgs/build-support/pkg-config-wrapper/default.nix   | 2 ++
 pkgs/build-support/pkg-config-wrapper/setup-hook.sh | 6 ++++++
 pkgs/development/compilers/rust/rustc.nix           | 7 -------
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index 312d2fe02610..e255ee0ffce1 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -3,6 +3,7 @@
 
 { stdenvNoCC
 , lib
+, rust
 , buildPackages
 , pkg-config
 , baseBinName ? "pkg-config"
@@ -39,6 +40,7 @@ stdenv.mkDerivation {
   shell = getBin stdenvNoCC.shell + stdenvNoCC.shell.shellPath or "";
 
   inherit targetPrefix suffixSalt baseBinName;
+  rustTarget = replaceStrings ["-"] ["_"] (rust.toRustTarget targetPlatform);
 
   outputs = [ "out" ] ++ optionals propagateDoc ([ "man" ] ++ optional (pkg-config ? doc) "doc");
 
diff --git a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
index 34f1a999a82e..4eaafd900043 100644
--- a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
+++ b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
@@ -25,5 +25,11 @@ addEnvHooks "$targetOffset" pkgConfigWrapper_addPkgConfigPath
 
 export PKG_CONFIG${role_post}=@targetPrefix@@baseBinName@
 
+# The Rust pkg-config crate does not support prefixed pkg-config executables[1],
+# but it does support checking these idiosyncratic PKG_CONFIG_${TRIPLE}
+# environment variables.
+# [1]: https://github.com/rust-lang/pkg-config-rs/issues/53
+export PKG_CONFIG_@rustTarget@=@targetPrefix@@baseBinName@
+
 # No local scope in sourced file
 unset -v role_post
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index eb0304aca187..472c1019d06a 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -41,13 +41,6 @@ in stdenv.mkDerivation rec {
   # See: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-471624656
   stripDebugList = [ "bin" ];
 
-  # The Rust pkg-config crate does not support prefixed pkg-config executables[1],
-  # but it does support checking these idiosyncratic PKG_CONFIG_${TRIPLE}
-  # environment variables.
-  # [1]: https://github.com/rust-lang/pkg-config-rs/issues/53
-  "PKG_CONFIG_${builtins.replaceStrings ["-"] ["_"] (rust.toRustTarget stdenv.buildPlatform)}" =
-    "${pkgsBuildHost.stdenv.cc.targetPrefix}pkg-config";
-
   NIX_LDFLAGS = toString (
        # when linking stage1 libstd: cc: undefined reference to `__cxa_begin_catch'
        optional (stdenv.isLinux && !withBundledLLVM) "--push-state --as-needed -lstdc++ --pop-state"

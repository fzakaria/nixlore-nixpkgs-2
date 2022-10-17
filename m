From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkg-config: set pkg-config-rs-compatible env vars
Date: Mon, 17 Oct 2022 00:20:52 +0000
Message-ID: <196333.patch.bb8e17d9447f@nixpkgs.nixlore.dev>
In-Reply-To: <196333@nixpkgs.nixlore.dev>
References: <196333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196333/commits/bb8e17d9447f266214a451cf5281e6b4dcb282f0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already set by the rustc derivation, but by doing it
everywhere pkg-config is used, the necessary environment variables will
also be set for other Rust packages that need them, like cargo.
---
 pkgs/build-support/pkg-config-wrapper/default.nix   | 1 +
 pkgs/build-support/pkg-config-wrapper/setup-hook.sh | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index da77765f82d3..3bddc44340dd 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation {
 
   env = {
     shell = getBin stdenvNoCC.shell + stdenvNoCC.shell.shellPath or "";
+    inherit (targetPlatform.rust) cargoEnvVarTarget;
     wrapperName = "PKG_CONFIG_WRAPPER";
     inherit targetPrefix suffixSalt baseBinName;
   };
diff --git a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
index 34f1a999a82e..f8785533a8f0 100644
--- a/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
+++ b/pkgs/build-support/pkg-config-wrapper/setup-hook.sh
@@ -25,5 +25,11 @@ addEnvHooks "$targetOffset" pkgConfigWrapper_addPkgConfigPath
 
 export PKG_CONFIG${role_post}=@targetPrefix@@baseBinName@
 
+# The Rust pkg-config crate does not support prefixed pkg-config executables[1],
+# but it does support checking these idiosyncratic PKG_CONFIG_${TRIPLE}
+# environment variables.
+# [1]: https://github.com/rust-lang/pkg-config-rs/issues/53
+export PKG_CONFIG_@cargoEnvVarTarget@=@targetPrefix@@baseBinName@
+
 # No local scope in sourced file
 unset -v role_post

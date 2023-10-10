From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust.lib.envVars: remove CC_* and CXX_*
Date: Tue, 10 Oct 2023 08:00:19 +0000
Message-ID: <260167.patch.fab20ea4fe07@nixpkgs.nixlore.dev>
In-Reply-To: <260167@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167/commits/fab20ea4fe07ba075cf6e1a930899ed3235b482e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since all we care about are the build and host compilers, we can let
cc-rs find those by using the CC, CXX, HOST_CC, and HOST_CXX
variables.  There's no need for explicit target names.
---
 pkgs/build-support/rust/lib/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index deee40d5375c..f62ff2758a96 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -124,11 +124,7 @@ rec {
     #
     setEnv = ''
     env \
-      "CC_${toRustTargetForUseInEnvVars stdenv.hostPlatform}=${ccForHost}" \
-      "CXX_${toRustTargetForUseInEnvVars stdenv.hostPlatform}=${cxxForHost}" \
       "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.hostPlatform}_LINKER=${ccForHost}" \
-      "CC_${toRustTargetForUseInEnvVars stdenv.buildPlatform}=${ccForBuild}" \
-      "CXX_${toRustTargetForUseInEnvVars stdenv.buildPlatform}=${cxxForBuild}" \
       "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.buildPlatform}_LINKER=${ccForBuild}" \
       "CARGO_BUILD_TARGET=${rustBuildPlatform}" \
       "HOST_CC=${buildPackages.stdenv.cc}/bin/cc" \

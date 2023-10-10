From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rust.lib.envVars: remove target variables
Date: Tue, 10 Oct 2023 08:00:18 +0000
Message-ID: <260167.patch.12cec83ddb4b@nixpkgs.nixlore.dev>
In-Reply-To: <260167@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167/commits/12cec83ddb4bf5e634d1bd949c3066adbfab9024
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo will never build for the target platform.

Even if cc-rs wanted to, it currently wouldn't work anyway, because
cc-rs expects its variables (CC_* and CXX_*) not to capitalize the
target names.
---
 pkgs/build-support/rust/lib/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
index ceca7323176c..deee40d5375c 100644
--- a/pkgs/build-support/rust/lib/default.nix
+++ b/pkgs/build-support/rust/lib/default.nix
@@ -124,21 +124,9 @@ rec {
     #
     setEnv = ''
     env \
-    ''
-    # Due to a bug in how splicing and targetPackages works, in
-    # situations where targetPackages is irrelevant
-    # targetPackages.stdenv.cc is often simply wrong.  We must omit
-    # the following lines when rustTargetPlatform collides with
-    # rustHostPlatform.
-    + lib.optionalString (rustTargetPlatform != rustHostPlatform) ''
-      "CC_${toRustTargetForUseInEnvVars stdenv.targetPlatform}=${ccForTarget}" \
-      "CXX_${toRustTargetForUseInEnvVars stdenv.targetPlatform}=${cxxForTarget}" \
-      "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.targetPlatform}_LINKER=${ccForTarget}" \
-    '' + ''
       "CC_${toRustTargetForUseInEnvVars stdenv.hostPlatform}=${ccForHost}" \
       "CXX_${toRustTargetForUseInEnvVars stdenv.hostPlatform}=${cxxForHost}" \
       "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.hostPlatform}_LINKER=${ccForHost}" \
-    '' + ''
       "CC_${toRustTargetForUseInEnvVars stdenv.buildPlatform}=${ccForBuild}" \
       "CXX_${toRustTargetForUseInEnvVars stdenv.buildPlatform}=${cxxForBuild}" \
       "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.buildPlatform}_LINKER=${ccForBuild}" \

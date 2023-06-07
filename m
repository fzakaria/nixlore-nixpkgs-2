From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoBuildHook: don't let cargo strip
Date: Wed, 07 Jun 2023 17:48:52 +0000
Message-ID: <236490.patch.f5d83840943f@nixpkgs.nixlore.dev>
In-Reply-To: <236490@nixpkgs.nixlore.dev>
References: <236490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236490/commits/f5d83840943fb336a89d220e104045d7771df68e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes debug info of cloud-hypervisor, which recently added
strip = true to its release profile in Cargo.toml.
---
 pkgs/build-support/rust/hooks/cargo-build-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 7503fae4cd7f..af94e02e38ae 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -5,6 +5,10 @@ cargoBuildHook() {
 
     runHook preBuild
 
+    # Let stdenv handle stripping, for consistency and to not break
+    # separateDebugInfo.
+    export "CARGO_PROFILE_${cargoBuildType@U}_STRIP"=false
+
     if [ ! -z "${buildAndTestSubdir-}" ]; then
         # ensure the output doesn't end up in the subdirectory
         export CARGO_TARGET_DIR="$(pwd)/target"

From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargoSetupHook: use environment flags instead of config file
Date: Sat, 11 Mar 2023 12:27:51 +0000
Message-ID: <220660.patch.4bc7be6aece4@nixpkgs.nixlore.dev>
In-Reply-To: <220660@nixpkgs.nixlore.dev>
References: <220660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220660/commits/4bc7be6aece48b978fca982f551f6ddf0703e210
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/hooks/cargo-setup-hook.sh            |  2 --
 pkgs/build-support/rust/hooks/default.nix     | 19 ++++++++-----------
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 90a81d68b520..cf7a18cfd633 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -28,9 +28,7 @@ cargoSetupPostUnpackHook() {
       --subst-var-by vendor "$cargoDepsCopy"
     cat ${tmp_config} >> .cargo/config
 
-    cat >> .cargo/config <<'EOF'
     @cargoConfig@
-EOF
 
     echo "Finished cargoSetupPostUnpackHook"
 }
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index b4034120103e..0adb5255a042 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -20,6 +20,7 @@ let
   shortTarget = if targetIsJSON then
       (lib.removeSuffix ".json" (builtins.baseNameOf "${target}"))
     else target;
+  shortTargetEnv = lib.replaceStrings ["-"] ["_"] (lib.toUpper shortTarget);
   ccForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
   cxxForBuild = "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}c++";
   ccForHost = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
@@ -95,18 +96,14 @@ in {
         # when cross-compiling.
         #
         # [1]: https://github.com/rust-lang/compiler-team/issues/422
-        cargoConfig = ''
-          [host]
-          "linker" = "${ccForBuild}"
-          "rustflags" = [ "-C", "target-feature=${if stdenv.buildPlatform.isStatic then "+" else "-"}crt-static" ]
-
-          [target."${shortTarget}"]
-          "linker" = "${ccForHost}"
-          "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
 
-          [unstable]
-          host-config = true
-          target-applies-to-host = true
+        cargoConfig = ''
+          export CARGO_UNSTABLE_HOST_CONFIG=true
+          export CARGO_UNSTABLE_TARGET_APPLIES_TO_HOST=true
+          export CARGO_HOST_LINKER="${ccForBuild}"
+          export CARGO_HOST_RUSTFLAGS="-C target-feature=${if stdenv.buildPlatform.isStatic then "+" else "-"}crt-static"
+          export CARGO_TARGET_${shortTargetEnv}_LINKER="${ccForHost}"
+          export CARGO_TARGET_${shortTargetEnv}_RUSTFLAGS="-C target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static"
         '';
 
         # https://github.com/NixOS/nixpkgs/issues/201254

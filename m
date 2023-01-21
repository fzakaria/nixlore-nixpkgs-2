From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: use {build,host}Platform.{gcc.arch,rust.flags}
Date: Sat, 21 Jan 2023 03:42:49 +0000
Message-ID: <211868.patch.b9d4aa569dbf@nixpkgs.nixlore.dev>
In-Reply-To: <211868@nixpkgs.nixlore.dev>
References: <211868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211868/commits/b9d4aa569dbf30a658b264af709974686c58da47
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes `rustc` to use `stdenv.hostPlatform.gcc.arch`, if
present, to set `-C target-cpu`, and do similarly for the
`buildPlatform`.  Commented-out lines to do similarly for `gcc.tune`
are included, to be uncommented once `-Z tune-cpu` is stabilized.

This commit also allows passing arbitrary `rustc` flags through
`{build,host}Platform.rust.flags`.
---
 pkgs/build-support/rust/hooks/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 168224e39b35..0ca151dfc14d 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -27,6 +27,18 @@ let
   rustBuildPlatform = rust.toRustTarget stdenv.buildPlatform;
   rustTargetPlatform = rust.toRustTarget stdenv.hostPlatform;
   rustTargetPlatformSpec = rust.toRustTargetSpec stdenv.hostPlatform;
+
+  rustFlagsFor = plat: [
+    # https://doc.rust-lang.org/rustc/codegen-options/index.html#target-feature
+    "-C" "target-feature=${if plat.isStatic then "+" else "-"}crt-static"
+  ] ++ lib.optionals (plat ? gcc.arch) [
+    # https://doc.rust-lang.org/rustc/codegen-options/index.html#target-cpu
+    #"-C" "target-cpu=${plat.gcc.arch}"
+  ] ++ lib.optionals (plat ? gcc.tune) [
+    # https://doc.rust-lang.org/rustc/codegen-options/index.html#tune-cpu
+    #"-Z" "tune-cpu=${plat.gcc.tune}"  # nightly builds only; uncomment when stabilized
+  ] ++ (plat.rustc.flags or []);
+
 in {
   cargoBuildHook = callPackage ({ }:
     makeSetupHook {
@@ -98,11 +110,11 @@ in {
         cargoConfig = ''
           [host]
           "linker" = "${ccForBuild}"
-          "rustflags" = [ "-C", "target-feature=${if stdenv.buildPlatform.isStatic then "+" else "-"}crt-static" ]
+          "rustflags" = [ ${lib.concatMapStringsSep ", " (f: "\"${builtins.toString f}\"") (rustFlagsFor stdenv.buildPlatform)} ]
 
           [target."${shortTarget}"]
           "linker" = "${ccForHost}"
-          "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
+          "rustflags" = [ ${lib.concatMapStringsSep ", " (f: "\"${builtins.toString f}\"") (rustFlagsFor stdenv.hostPlatform)} ]
 
           [unstable]
           host-config = true

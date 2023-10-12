From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: Enable profiling support for Darwin builds
Date: Thu, 12 Oct 2023 16:34:07 +0000
Message-ID: <260725.patch.8ca6628afbe9@nixpkgs.nixlore.dev>
In-Reply-To: <260725@nixpkgs.nixlore.dev>
References: <260725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260725/commits/8ca6628afbe9b3aaa2c7fcb4b1820fedef2d1ad3
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matches upstream behavior of CI builds:

- [x86_64-darwin](https://github.com/rust-lang/rust/blob/19149d1ea92f79874420f9268d891b11a79e1eec/src/ci/github-actions/ci.yml#L483)
- [aarch64-darwin](https://github.com/rust-lang/rust/blob/19149d1ea92f79874420f9268d891b11a79e1eec/src/ci/github-actions/ci.yml#L527)

This will allow building `cargo-llvm-cov` on Darwin.
---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 8cbe04532fb9..26d6e4fc0093 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -155,7 +155,7 @@ in stdenv.mkDerivation (finalAttrs: {
     # Since fastCross only builds std, it doesn't make sense (and
     # doesn't work) to build a linker.
     "--disable-llvm-bitcode-linker"
-  ] ++ optionals (stdenv.isLinux && !stdenv.targetPlatform.isRedox && !(stdenv.targetPlatform.useLLVM or false)) [
+  ] ++ optionals ((stdenv.isLinux || stdenv.isDarwin) && !stdenv.targetPlatform.isRedox && !(stdenv.targetPlatform.useLLVM or false)) [
     "--enable-profiler" # build libprofiler_builtins
   ] ++ optionals stdenv.buildPlatform.isMusl [
     "${setBuild}.musl-root=${pkgsBuildBuild.targetPackages.stdenv.cc.libc}"

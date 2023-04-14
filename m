From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] stuff
Date: Fri, 14 Apr 2023 12:33:18 +0000
Message-ID: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/de884df79fdf48eda5c75829bfc7b9d245943e7a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                      |  2 --
 lib/systems/inspect.nix                       |  2 --
 .../development/compilers/llvm/15/default.nix |  6 ++--
 .../compilers/llvm/15/libcxxabi/default.nix   |  2 +-
 pkgs/tools/misc/lanzaboote/default.nix        | 29 ++++++-------------
 5 files changed, 13 insertions(+), 28 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index c1ef8fd23d0a..ab50753ad16e 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -191,8 +191,6 @@ rec {
     };
   };
 
-
-
   aarch64-embedded = {
     config = "aarch64-none-elf";
     libc = "newlib";
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 2dfdd26f0413..80807f8ae79c 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -6,8 +6,6 @@ with lib.lists;
 let abis_ = abis; in
 let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis_; in
 
-# TODO: isUefi
-
 rec {
   # these patterns are to be matched against {host,build,target}Platform.parsed
   patterns = rec {
diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index 7ecc2dcffc07..ce06149e62c1 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -210,7 +210,7 @@ in let
 
     clangUseLLVM =
     if stdenv.targetPlatform.libc == null then
-      builtins.trace "yo" tools.clangNoLibc # TODO: gate correctly...
+      tools.clangNoLibc
     else wrapCCWith rec {
       cc = tools.clang-unwrapped;
       libcxx = targetLlvmLibraries.libcxx;
@@ -218,7 +218,7 @@ in let
       extraPackages = [
         libcxx.cxxabi
         targetLlvmLibraries.compiler-rt
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.libc != null) [ # TODO: gate on uefi correctly
+      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isUefi) [
         targetLlvmLibraries.libunwind
       ];
       extraBuildCommands = mkExtraBuildCommands cc;
@@ -227,7 +227,7 @@ in let
           "-Wno-unused-command-line-argument"
           "-B${targetLlvmLibraries.compiler-rt}/lib"
         ]
-        ++ lib.optional (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.libc != null) "--unwindlib=libunwind" # TODO: gate on UEFI correctly
+        ++ lib.optional (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isUefi) "--unwindlib=libunwind"
         ++ lib.optional
           (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
           "-lunwind"
diff --git a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
index ad7c7a2c5ce9..a96080c22cad 100644
--- a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ninja python3 ];
-  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm && stdenv.hostPlatform.libc != null) libunwind;
+  buildInputs = lib.optional (!stdenv.isDarwin && !stdenv.hostPlatform.isWasm && !stdenv.hostPlatform.isUefi) libunwind;
 
   cmakeFlags = [
     "-DLLVM_ENABLE_RUNTIMES=libcxxabi"
diff --git a/pkgs/tools/misc/lanzaboote/default.nix b/pkgs/tools/misc/lanzaboote/default.nix
index 3aea9b4681f8..1b597478c55f 100644
--- a/pkgs/tools/misc/lanzaboote/default.nix
+++ b/pkgs/tools/misc/lanzaboote/default.nix
@@ -1,31 +1,20 @@
-{ rustPlatform, stdenv, fetchFromGitHub, lib, breakpointHook }: rustPlatform.buildRustPackage {
+{ rustPlatform, stdenv, fetchFromGitHub, lib }:
+rustPlatform.buildRustPackage {
   pname = "lanzaboote-stub";
-  version = "0.3.0";
+  version = "0.4.0";
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "lanzaboote";
-    rev = "83a357eb7c261c82e2fa6412216b3c4f8f0d1d18";
-    hash = "sha256-jWmTTUejSCa5qO0D/FJMbgXKdFEllRdvA+jG0KX+MfY=";
+    rev = "b21c4007afaf461834da091afe7ba8b37331de65";
+    hash = "sha256-WmuqqaHfDEXoNDcZ7jT4XdOxJqVbbVFZa89BtmLMENQ=";
   };
   sourceRoot = "source/rust/stub";
 
-  cargoHash = "sha256-FlnheCgowYsEHcFMn6k8ESxDuggbO4tNdQlOjUIj7oE=";
-
-  # TODO: limit supported platforms to UEFI
-  meta.platforms = lib.platforms.all;
+  cargoHash = lib.fakeHash;
 
   # `cc-wrapper`/our clang doesn't understand MSVC link opts (hack):
-  RUSTFLAGS = "-Clinker=${stdenv.cc.targetPrefix}ld.lld -Clinker-flavor=lld-link";
-
-  # `/`-style parameters are confused for bad paths.
-  NIX_ENFORCE_PURITY = 0;
-  hardeningDisable = [ "all" ];
-  auditable = false;
+  # RUSTFLAGS = "-Clinker=${stdenv.cc.targetPrefix}ld.lld -Clinker-flavor=lld-link";
 
-  # nativeBuildInputs = [ breakpointHook ];
-
-  # Note: broken on i686-uefi: `flush_instruction_cache` is called but not
-  # defined
-  #
-  # TODO(@raitobezarius)
+  # TODO: limit supported platforms to UEFI
+  meta.platforms = lib.platforms.all;
 }

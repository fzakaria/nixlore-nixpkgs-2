From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Tue, 31 Oct 2023 15:00:02 +0000
Message-ID: <220595.c1787393460@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-1787393460
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a while. Now I finally figured out how the circular dependency occurs. 

Recall that in our original implementation, we imitate gcc

https://github.com/NixOS/nixpkgs/blob/5c5ca018c8f2d819ef94429a5358af96533ff6b9/pkgs/development/compilers/gcc/common/configure-flags.nix#L38

and add the following flags to clang

```diff
diff --git a/pkgs/development/compilers/llvm/12/clang/default.nix b/pkgs/development/compilers/llvm/12/clang/default.nix
index 7ecd4efc0837..d8f6e50b348c 100644
--- a/pkgs/development/compilers/llvm/12/clang/default.nix
+++ b/pkgs/development/compilers/llvm/12/clang/default.nix
@@ -2,6 +2,7 @@
 , buildLlvmTools
 , fixDarwinDylibNames
 , enableManpages ? false
+, targetPackages
 }:

 let
@@ -40,6 +41,8 @@ let
     ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
       "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
       "-DCLANG_TABLEGEN=${buildLlvmTools.libclang.dev}/bin/clang-tblgen"
+    ] ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform) [
+      "-DCLANG_DEFAULT_LINKER=${targetPackages.stdenv.cc.bintools}/bin/${stdenv.targetPlatform.config}-ld"
     ];

     patches = [
```
This change introduced two circles:

## Circle 1

1. `pkgsCross.wasi32.wasilibc`

2. depends on `pkgsCross.wasi32.buildPackages.llvmPackages.clangNoLibc` 
> `wasilibc` is built with `crossLibcStdenv` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L21684-L21686)), whose compiler is `builcPackages.llvmPackages.clangNoLibc` for wasi32 ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L15942-L15945))

3. depends on `pkgsCross.wasi32.buildPackages.llvmPackages.tools.clang-unwrapped`

4. depends on `pkgsCross.wasi32.(buildPackages.targetPackages.)stdenv.cc.bintools`
>  via our newly added `cmakeFlags`

5. depends on `pkgsCross.wasi32.wasilibc` (bintools-wrapper)
> `pkgsCross.wasi32.stdenv.cc` is `pkgsCross.wasi32.buildPackages.llvmPackages.clang` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/stdenv/cross/default.nix#L75)), which is `pkgsCross.wasi32.buildPackages.llvmPackages.clangUseLLVM` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/development/compilers/llvm/12/default.nix#L109)).
>
> Hence `pkgsCross.wasi32.stdenv.cc.bintools` is `pkgsCross.wasi32.buildPackages.llvmPackages.bintools`,
> which is a wrapper created by `wrapBintoolsWith`, introducing `pkgsCross.wasi32.buildPackages.libcCross` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L17470)),
> which is `pkgsCross.wasi.(buildPackages.targetPackages.)wasilibc` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L21666))

How does gcc avoid this circle? The magic occurs in the last dependency step. For gcc-based pkgsCross, `libcCross` is `glibcCross` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L21648)), built with `gccCrossLibcStdenv.cc` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L21623)), whose compiler is `gccWithoutTargetLibc` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L15940)). `gccWithoutTargetLibc` is built with override `targetPackages.stdenv.cc.bintools = binutilsNoLibc` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/top-level/all-packages.nix#L15965)), thus not depending on target libc.

Now we do the same thing to `clang`, we want `pkgsCross.wasi32.wasilibc` not depending on a bintools containing libc. Since `pkgsCross.wasi32.wasilibc` is built with `pkgsCross.wasi32.buildPackages.clangNoLibc`, we use the following overrides to cut the circle on dependency 4:

```diff
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index b976dd2ee67a..81bed7d9db96 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -210,7 +210,9 @@ let
     };

     clangNoLibc = wrapCCWith rec {
-      cc = tools.clang-unwrapped;
+      cc = tools.clang-unwrapped.override {
+        targetPackages.stdenv.cc.bintools = bintoolsNoLibc';
+      };
       libcxx = null;
       bintools = bintoolsNoLibc';
       extraPackages = [
@@ -223,7 +225,9 @@ let
     };
```

## Circle 2
But the story is not coming to the end. There is another circle:

1. `pkgsCross.wasi32.wasilibc`
2. depends on `pkgsCross.wasi32.buildPackages.llvmPackages.clangNoLibc` (same as circle 1)
3. depends on `pkgsCross.wasi32.llvmPackages.compiler-rt` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/development/compilers/llvm/12/default.nix#L217))
4. depends on `pkgsCross.wasi32.buildPackages.llvmPackages.clangNoCompilerRt` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/development/compilers/llvm/12/default.nix#L259))
5. depends on `pkgsCross.wasi32.buildPackages.llvmPackages.clang-unwrapped` ([ref](https://github.com/NixOS/nixpkgs/blob/87f99309e0ca0873af7b6b8e1c61d7a72d6ea845/pkgs/development/compilers/llvm/12/default.nix#L226))
6. depends on `pkgsCross.wasi32.(buildPackages.targetPackages.)stdenv.cc.bintools` (via our newly added cmakeFlags)
7. … (follow the steps 4 and 5 in circle 1)
8. depends on `pkgsCross.wasi32.wasilibc`

Luckily similar solution works:
```diff
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index b976dd2ee67a..81bed7d9db96 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -223,7 +225,9 @@ let
     };

     clangNoCompilerRt = wrapCCWith rec {
-      cc = tools.clang-unwrapped;
+      cc = tools.clang-unwrapped.override {
+        targetPackages.stdenv.cc.bintools = bintoolsNoLibc';
+      };
       libcxx = null;
       bintools = bintoolsNoLibc';
       extraPackages = [ ];
```

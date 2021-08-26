From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Thu, 26 Aug 2021 01:00:37 +0000
Message-ID: <135628.c905977804@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905977804
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing your PR and looking at https://reviews.llvm.org/D103876 I realized that we can cleanly backport that patch:

```diff
--- a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, llvm_meta, version, fetch, cmake, python3, libllvm, libcxxabi }:
+{ lib, stdenv, llvm_meta, version, fetch, cmake, python3, libllvm, libcxxabi
+, fetchpatch
+}:
 
 let
 
@@ -58,6 +60,12 @@ stdenv.mkDerivation {
     # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
     # extra `/`.
     ./normalize-var.patch
+    (fetchpatch {
+      url = "https://reviews.llvm.org/file/data/n6z5elhxvpqdu7xmvnlb/PHID-FILE-eqbsuxrqbr2uphjdn7zl/D103876.diff";
+      sha256 = "1xinrxqjz7z6cik4s14qirc08j9mj7gbqyv199mmhzqcjvh88j0x";
+      stripLen = 2;
+      extraPrefix = "";
+    })
   ]# ++ lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch
     # Prevent a compilation error on darwin
     ++ lib.optional stdenv.hostPlatform.isDarwin ./darwin-targetconditionals.patch
 ```

and then get rid of the compiler-rt-libc/compiler-rt-no-libc conditional in my original patch. This fixes pkgsCross.riscv32-embedded.buildPackages.clang_12 as well.

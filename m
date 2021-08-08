From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_13: Forward port the patches from llvmPackages_12
Date: Sun, 08 Aug 2021 21:08:54 +0000
Message-ID: <133168.c894855756@nixpkgs.nixlore.dev>
In-Reply-To: <133168@nixpkgs.nixlore.dev>
References: <133168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133168#issuecomment-894855756
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133168` at c8db49f0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages skipped due to time constraints:

- lldb_13 (llvmPackages_13.lldb)
- llvmPackages_13.clang (llvmPackages_13.libstdcxxClang)
- llvmPackages_13.libclang (llvmPackages_13.clang-unwrapped)
- llvmPackages_13.clangNoCompilerRt
- llvmPackages_13.clangNoCompilerRtWithLibc
- llvmPackages_13.clangNoLibc
- llvmPackages_13.clangNoLibcxx
- llvmPackages_13.clangUseLLVM
- llvmPackages_13.libcxxClang
- llvmPackages_13.libcxxStdenv
- ...

  2 packages built successfully:

- llvmPackages_13.clang-manpages
- llvmPackages_13.compiler-rt (llvmPackages_13.compiler-rt-libc ,llvmPackages_13.compiler-rt-no-libc)

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/13/lldb/default.nix:40:5:
```
   |
40 |     ./gnu-install-dirs.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/13/clang/default.nix:37:7:
```
   |
37 |       ./purity.patch
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/llvm/13/clang/default.nix:108:5:
```
    |
108 |     installPhase = ''
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/13/lldb/default.nix:35:5:
```
   |
35 |     (runCommand "resource-dir.patch" {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/llvm/13/clang/default.nix:104:5:
```
    |
104 |     buildPhase = ''
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/13/lldb/default.nix:34:5:
```
   |
34 |     ./procfs.patch
   |     ^
```

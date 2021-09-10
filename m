From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] clang-tools: fix missing extra tools
Date: Fri, 10 Sep 2021 00:18:16 +0000
Message-ID: <137184.c916529314@nixpkgs.nixlore.dev>
In-Reply-To: <137184@nixpkgs.nixlore.dev>
References: <137184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137184#issuecomment-916529314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137184` at 3ad9f79e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages skipped due to time constraints:

- chromium
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang)
- lldb_12 (llvmPackages_12.lldb)
- llvmPackages_12.clang-manpages
- llvmPackages_12.clangNoCompilerRt
- llvmPackages_12.clangNoCompilerRtWithLibc
- llvmPackages_12.clangNoLibc
- llvmPackages_12.clangNoLibcxx
- llvmPackages_12.clangUseLLVM
- llvmPackages_12.libcxxClang
- ...

  1 package built successfully:

- llvmPackages_12.libclang (llvmPackages_12.clang-unwrapped)

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/12/clang/default.nix:47:7:
```
   |
47 |       ./purity.patch
   |       ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang-cpp.' doesn't match anything in file '/nix/store/9367iikl6dxzh4204nhd81cfrwwx9ryx-clang-12.0.1/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' ${CMAKE_SOURCE_DIR}/../clang-tools-extra' doesn't match anything in file '/build/clang/tools/extra/clangd/quality/CompletionModel.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang.' doesn't match anything in file '/nix/store/9367iikl6dxzh4204nhd81cfrwwx9ryx-clang-12.0.1/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
--------

Result of `nixpkgs-review pr 137184` at 3ad9f79e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages skipped due to time constraints:

- chromium
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang)
- lldb_12 (llvmPackages_12.lldb)
- llvmPackages_12.clang-manpages
- llvmPackages_12.clangNoCompilerRt
- llvmPackages_12.clangNoCompilerRtWithLibc
- llvmPackages_12.clangNoLibc
- llvmPackages_12.clangNoLibcxx
- llvmPackages_12.clangUseLLVM
- llvmPackages_12.libcxxClang
- ...

  1 package built successfully:

- llvmPackages_12.libclang (llvmPackages_12.clang-unwrapped)

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/llvm/12/clang/default.nix:47:7:
```
   |
47 |       ./purity.patch
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/llvm/12/clang/default.nix:118:5:
```
    |
118 |     installPhase = ''
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang.' doesn't match anything in file '/nix/store/z72n6ca8sv4ahrxvmprf8q1s7rhqf22k-clang-12.0.1/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libclang-cpp.' doesn't match anything in file '/nix/store/z72n6ca8sv4ahrxvmprf8q1s7rhqf22k-clang-12.0.1/lib/cmake/clang/ClangTargets-release.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/compilers/llvm/12/clang/default.nix:114:5:
```
    |
114 |     buildPhase = ''
    |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern ' ${CMAKE_SOURCE_DIR}/../clang-tools-extra' doesn't match anything in file '/build/clang/tools/extra/clangd/quality/CompletionModel.cmake'
Near pkgs/development/compilers/llvm/12/clang/default.nix:98:0:
```
   |
98 |       description = "A C language family frontend for LLVM";
   | ^
```

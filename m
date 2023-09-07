From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tests.cc-wrapper: run on more compilers
Date: Thu, 07 Sep 2023 03:55:02 +0000
Message-ID: <253752.rc1318054626@nixpkgs.nixlore.dev>
In-Reply-To: <253752.patch.2d15039387a2@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev> <253752.patch.2d15039387a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752#discussion_r1318054626
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix

`tests.cc-wrapper.llvmPackages_15.libcxx` fails with
```
cc-wrapper-test-clang-libcxx> checking whether compiler builds valid C++ binaries...
cc-wrapper-test-clang-libcxx> -/nix/store/8zxgqm6d879hskwh5g1l4crysl01kdv0-binutils-2.40/bin/ld: cannot find l: No such file or directory
```
```diff
$ diff pkgs/development/compilers/llvm/15/libcxx/default.nix pkgs/development/compilers/llvm/16/libcxx/default.nix
50,51d49
<   ] ++ lib.optionals stdenv.hostPlatform.isMusl [
<     ../../libcxx-0001-musl-hacks.patch
82,83d79
<       # (Backport fix from 16, which has LIBCXX_ADDITIONAL_LIBRARIES, but 15
<       # does not appear to)
86c82
<       #   -DLLVM_ENABLE_PROJECTS=libcxxabi;libunwind
---
>       #   -DLLVM_ENABLE_PROJECTS=libcxxabi;libunwinder
89,90c85
<       # "-DLIBCXX_ADDITIONAL_LIBRARIES=unwind"
<       "-DCMAKE_SHARED_LINKER_FLAGS=-lunwind"
---
>       "-DLIBCXX_ADDITIONAL_LIBRARIES=unwind"
```
the cause does not appear to be any of these diffs

From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Tue, 23 Nov 2021 20:23:47 +0000
Message-ID: <126411.rc755477166@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734712046@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734712046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r755477166
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
> @@ -1,4 +1,6 @@
>  { lib, stdenv, llvm_meta, cmake, fetch, libcxx, libunwind, llvm, version
> +, standalone ? stdenv.hostPlatform.useLLVM or false
> +, withLibunwind ? !stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm

I've done this for LLVM 12 and 13 now. Older LLVM posed some challenges so I'd rather skip them. The only place this is in use so far is the Darwin stdenv and we wouldn't use older LLVMs for that anyway, going forward.

I do want to note that this is basically a cargo-cult of the changes for LLVM 7. I did run into this problem [here](https://gist.github.com/toonn/2dfb04d075db4bdaedb0504339a74046#stdenv-bootstrap-stage-3-ends-up-depending-on-llvm-11-libunwind) but I can't find a way to reproduce it. Even the example from the commit making the changes for LLVM 7 (fece3eb2e981b3bd9ea73b34f302ff3aa3d9f81c) doesn't help because I cannot figure out how to generate `<hash>-libc++-<version>`, note the `++` rather than `xx`.

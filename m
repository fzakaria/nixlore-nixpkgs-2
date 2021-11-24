From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 17:36:03 +0000
Message-ID: <126411.rc756301672@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734712046@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734712046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756301672
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
> @@ -1,4 +1,6 @@
>  { lib, stdenv, llvm_meta, cmake, fetch, libcxx, libunwind, llvm, version
> +, standalone ? stdenv.hostPlatform.useLLVM or false
> +, withLibunwind ? !stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm

Talked to @thefloweringash about this. The reason I couldn't generate a path with `libc++` is that [this changed in a refactor](https://github.com/NixOS/nixpkgs/commit/e0d3c9d0317edf7fd8d99e78066a7cdaf1c5da21)...

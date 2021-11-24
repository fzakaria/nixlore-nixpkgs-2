From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 00:39:31 +0000
Message-ID: <126411.rc755611024@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734712046@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734712046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r755611024
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
> @@ -1,4 +1,6 @@
>  { lib, stdenv, llvm_meta, cmake, fetch, libcxx, libunwind, llvm, version
> +, standalone ? stdenv.hostPlatform.useLLVM or false
> +, withLibunwind ? !stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm

> Older LLVM posed some challenges so I'd rather skip them.

That's unfortunate, but the main thing is that it's in the most recent version, so it gets carried forward when 13 is copied to 14, etc, so I think it's okay.

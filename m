From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 17:08:07 +0000
Message-ID: <126411.rc734712046@nixpkgs.nixlore.dev>
In-Reply-To: <126411.patch.efb10ab5dc18@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.patch.efb10ab5dc18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734712046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libcxxabi/default.nix b/pkgs/development/compilers/llvm/11/libcxxabi/default.nix
> @@ -1,4 +1,6 @@
>  { lib, stdenv, llvm_meta, cmake, fetch, libcxx, libunwind, llvm, version
> +, standalone ? stdenv.hostPlatform.useLLVM or false
> +, withLibunwind ? !stdenv.isDarwin && !stdenv.isFreeBSD && !stdenv.hostPlatform.isWasm

When changing LLVM files like this, please make the change to all appropriate versions, or the changes will be lost next time we upgrade.

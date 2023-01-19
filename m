From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: use libcxxrt on FreeBSD
Date: Thu, 19 Jan 2023 15:50:01 +0000
Message-ID: <211230.rc1081468187@nixpkgs.nixlore.dev>
In-Reply-To: <211230.rc1081446328@nixpkgs.nixlore.dev>
References: <211230@nixpkgs.nixlore.dev> <211230.rc1081446328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211230#discussion_r1081468187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
> @@ -125,7 +125,7 @@ let
>        cc = tools.clang-unwrapped;
>        libcxx = targetLlvmLibraries.libcxx;
>        extraPackages = [
> -        targetLlvmLibraries.libcxxabi
> +        libcxx.cxxabiLib

They're the same thing because of the `rec`, but I'll happily change it to be more explicit if you think it'd be better.

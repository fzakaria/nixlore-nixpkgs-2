From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 11:02:07 +0000
Message-ID: <133258.rc685914841@nixpkgs.nixlore.dev>
In-Reply-To: <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685914841
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -48,29 +50,54 @@ stdenv.mkDerivation rec {
> [...]
> +      else "libint2::simd::VectorSSEDouble"}"
> +  ];
>  
>    preConfigure = ''
>      ./autogen.sh
> +    ./configure --prefix=$(pwd) ${builtins.toString configureFlags}
> +    make export -j $NIX_BUILD_CORES
> +    tar -xf libint-${version}.tgz

At this point, I can see how splitting it up into two derivations could make sense:
1. Each of the derivations would be less hacky (?)
2. The AVX optimizations do not affect the code generation phase (?) and thus an optimized would be cheaper, when it only needs to recompile the generated code?
3. Would two derivations be more simple and readable?

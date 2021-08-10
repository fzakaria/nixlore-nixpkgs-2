From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 12:01:30 +0000
Message-ID: <133258.rc685951174@nixpkgs.nixlore.dev>
In-Reply-To: <133258.rc685914841@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.rc685914841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685951174
X-GitHub-Login: sheepforce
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

Yep, I think two are better. Maybe something like this:
```nix
let codeGen = stdenv.mkDerivation { .. };
    codeComp = stdenv.mkDerivation { .. };
in codeComp
```

I guess "yes" to all three points. But no idea what the Fortran problem is; I couldn't find anything similar in the libint issues and PRs. I will give it another try with 2 separate derivations.

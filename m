From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 18:58:46 +0000
Message-ID: <217585.rc1122181579@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121229900@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121229900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1122181579
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16103,7 +16103,10 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  tbb_2020_3 = callPackage ../development/libraries/tbb/2020_3.nix { };
> +  tbb_2021_8 = callPackage ../development/libraries/tbb { };
> +  # many packages fail with latest version, so they need to be updated one-by-one
> +  tbb = tbb_2020_3;

I think heuristics are possible but might be non-trivial to implement:

1. `nix` / `nixpkgs` does not exactly know it's runtime closures unti the package is built. At eval time we only see built depends in `buildInputs` / `nativeBuildInputs` and even that is both a too wide list and an incomplete list. Things like `{ foo }: stdenv.mkDerivation { .., postInstall = "echo LD_PRELOAD=${foo}/lib/libfoo.so.1 >> something"; }` don't have the `foo` in `*Inputs` as an expression, but does have it as a derivation input.

2. There are rare cases when we mix libraries, like cross-compilation, bootstrap and copied libraries (`libgcc_s.so` is provided by `gcc` and `glibc`).

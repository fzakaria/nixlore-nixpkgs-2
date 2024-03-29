From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 08:52:16 +0000
Message-ID: <243619.rc1544252582@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1288278266@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1288278266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544252582
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -226,6 +226,12 @@ stdenv.mkDerivation (rec {
> [...]
>        extraPrefix = "libraries/Cabal/Cabal/";
>      })
> +
> +    # We need to be able to set AR_STAGE0 and LD_STAGE0 when cross-compiling
> +    (fetchpatch {
> +      url = "https://gitlab.haskell.org/ghc/ghc/-/commit/8f7dd5710b80906ea7a3e15b7bb56a883a49fed8.patch";
> +      hash = "sha256-C636Nq2U8YOG/av7XQmG3L1rU0bmC9/7m7Hty5pm5+s=";
> +    })

I'd have used `autoreconfHook` everywhere, but it unfortunately didn't work for 8.8.4. Patching `configure` was the simplest fix I could come up with.

From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Fri, 29 Mar 2024 09:51:24 +0000
Message-ID: <243619.rc1544303241@nixpkgs.nixlore.dev>
In-Reply-To: <243619.rc1296646305@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.rc1296646305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1544303241
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -48,24 +48,33 @@
> [...]
>  assert !enableIntegerSimple -> gmp != null;
>  
>  # Cross cannot currently build the `haddock` program for silly reasons,
>  # see note [HADDOCK_DOCS].
> -assert (stdenv.targetPlatform != stdenv.hostPlatform) -> !enableHaddockProgram;
> +assert (stdenv.buildPlatform != stdenv.hostPlatform || stdenv.targetPlatform != stdenv.hostPlatform) -> !enableHaddockProgram;
> +
> +# GHC does not support building when all 3 platforms are different.

Noted, though I agree about the future-proofing (for both the comment and the asserts).

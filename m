From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Tue, 08 Jun 2021 07:51:53 +0000
Message-ID: <125977.rc647201392@nixpkgs.nixlore.dev>
In-Reply-To: <125977.rc647025363@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev> <125977.rc647025363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#discussion_r647201392
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -72,6 +72,10 @@ in {
>          else
>            packages.ghc865Binary;
>        inherit (buildPackages.python3Packages) sphinx;
> +      # Need to use apple's patched xattr until
> +      # https://github.com/xattr/xattr/issues/44 and
> +      # https://github.com/xattr/xattr/issues/55 are solved.
> +      inherit (buildPackages.darwin) xattr;

Due to lazy evaluation, the linux builds won't depend on nor evaluate `xattr`. The `darwin` package set exists on all plaforms, so that's no problem.

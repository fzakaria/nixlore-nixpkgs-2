From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Fri, 14 Jul 2023 14:06:51 +0000
Message-ID: <240387.rc1263779887@nixpkgs.nixlore.dev>
In-Reply-To: <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev> <240387.patch.72652d46c8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#discussion_r1263779887
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -109,20 +101,12 @@ in {
> [...]
> -  # https://github.com/qfpl/tasty-hedgehog/pull/63
> -  tasty-hedgehog = self.tasty-hedgehog_1_4_0_1;
> +  hedgehog = dontHaddock super.hedgehog;
>  
>    # https://github.com/dreixel/syb/issues/38
>    syb = dontCheck super.syb;
>  
>    splitmix = doJailbreak super.splitmix;

`stackage.yaml` has v0.1.0.4 which even allows GHC 9.6. So this shouldn't be needed for GHC 9.4.

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] haskellPackages: update stackage and hackage
Date: Sat, 06 Nov 2021 16:55:23 +0000
Message-ID: <144707.rc744145753@nixpkgs.nixlore.dev>
In-Reply-To: <144707.patch.af0eedf53108@nixpkgs.nixlore.dev>
References: <144707@nixpkgs.nixlore.dev> <144707.patch.af0eedf53108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144707#discussion_r744145753
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -218,9 +222,7 @@ self: super: {
> [...]
>    # hlint 3.3 needs a ghc-lib-parser newer than the one from stackage
>    hlint = super.hlint_3_3_4.overrideScope (self: super: {
> -    ghc-lib-parser = overrideCabal self.ghc-lib-parser_9_0_1_20210324 {
> -      doHaddock = false;
> -    };
> -    ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_0_0_4;
> +    ghc-lib-parser = self.ghc-lib-parser_9_2_1_20211101;
> +    ghc-lib-parser-ex = self.ghc-lib-parser-ex_9_2_0_1;

From my testing this doesn't compile this way, have you actually tested this change?

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiple ghc-9.4.x build fixes
Date: Thu, 02 Feb 2023 11:13:09 +0000
Message-ID: <214145.rc1094381316@nixpkgs.nixlore.dev>
In-Reply-To: <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
References: <214145@nixpkgs.nixlore.dev> <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094381316
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -184,22 +184,38 @@ in {
> [...]
> -  }) (disableCabalFlag "fixity-th" super.ormolu);
> +  ormolu = self.ormolu_0_5_2_0;
>    fourmolu = overrideCabal (drv: {
>      libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];
>    }) (disableCabalFlag "fixity-th" super.fourmolu_0_10_1_0);
> +
> +  # The Haskell library has additional dependencies when compiled with ghc-9.4.x.
> +  X11-xft = addExtraLibraries [pkgs.xorg.libXau pkgs.xorg.libXdmcp pkgs.expat] super.X11-xft;

This is due to https://github.com/haskell/cabal/issues/8455. This override should not be required, as it is clearly a Cabal bug. I would prefer that we not add such workarounds yet, hoping that a patch for the problem will become available.

Another possibility could be using Cabal 3.6 for building `Setup.hs`.

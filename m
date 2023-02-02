From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiple ghc-9.4.x build fixes
Date: Thu, 02 Feb 2023 11:57:53 +0000
Message-ID: <214145.rc1094426346@nixpkgs.nixlore.dev>
In-Reply-To: <214145.rc1094381316@nixpkgs.nixlore.dev>
References: <214145@nixpkgs.nixlore.dev> <214145.rc1094381316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094426346
X-GitHub-Login: peti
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

I would like to use GHC 9.4.4 *now*. Hoping that a patch might emerge on the future doesn't really help me much with that goal.

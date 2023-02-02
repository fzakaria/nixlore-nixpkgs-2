From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Multiple ghc-9.4.x build fixes
Date: Thu, 02 Feb 2023 11:10:39 +0000
Message-ID: <214145.rc1094379313@nixpkgs.nixlore.dev>
In-Reply-To: <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
References: <214145@nixpkgs.nixlore.dev> <214145.patch.20f68e74e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214145#discussion_r1094379313
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -184,22 +184,38 @@ in {
> [...]
>      hls-stylish-haskell-plugin = null;
>    };
>  
>    # https://github.com/tweag/ormolu/issues/941
> -  ormolu = overrideCabal (drv: {
> -    libraryHaskellDepends = drv.libraryHaskellDepends ++ [ self.file-embed ];
> -  }) (disableCabalFlag "fixity-th" super.ormolu);
> +  ormolu = self.ormolu_0_5_2_0;

```suggestion
  ormolu = doDistribute self.ormolu_0_5_2_0;
```

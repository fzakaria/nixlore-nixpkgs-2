From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc901.haskell-language-server: Fix build
Date: Sat, 18 Sep 2021 00:59:55 +0000
Message-ID: <138271.rc711415897@nixpkgs.nixlore.dev>
In-Reply-To: <138271.rc711105465@nixpkgs.nixlore.dev>
References: <138271@nixpkgs.nixlore.dev> <138271.rc711105465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138271#discussion_r711415897
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -104,14 +104,69 @@ self: super: {
> [...]
> +        url = "https://github.com/obsidiansystems/dependent-sum/commit/8cf4c7fbc3bfa2be475a17bb7c94a1e1e9a830b5.patch";
> +        sha256 = "02wyy0ciicq2x8lw4xxz3x5i4a550mxfidhm2ihh60ni6am498ff";
> +        stripLen = 2;
> +        extraPrefix = "";
> +      }));
> +
> +  hiedb = overrideCabal super.hiedb (old: {
> +    libraryHaskellDepends = old.libraryHaskellDepends ++ [self.ghc-api-compat];

Yes: https://github.com/wz1000/HieDb/blob/0e660aea0e2cf7a64c125b396b0229fcf679e6f7/hiedb.cabal#L74

From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 09:58:21 +0000
Message-ID: <90260.rc442747628@nixpkgs.nixlore.dev>
In-Reply-To: <90260.rc442602142@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev> <90260.rc442602142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#discussion_r442747628
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1490,4 +1489,41 @@ self: super: {
> [...]
> +    dependent-map = super.dependent-map_0_3_1_0;
> +  }) (drv: {
> +    postPatch = (drv.postPatch or "") + ''
> +      substituteInPlace reflex.cabal --replace "haskell-src-exts >=1.16 && <1.23" "haskell-src-exts -any"
> +      substituteInPlace reflex.cabal --replace "these >=1 && <1.1" "these -any"
> +      substituteInPlace reflex.cabal --replace "dependent-sum >=0.6 && <0.7" "dependent-sum -any"
> +    '';
> +  })));

Is fetchpatch on an upstream PR in general preferable to e.g. jailbreaking?

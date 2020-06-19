From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] Fix reflex, reflex-dom and dependencies.
Date: Fri, 19 Jun 2020 02:45:41 +0000
Message-ID: <90260.rc442602142@nixpkgs.nixlore.dev>
In-Reply-To: <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
References: <90260@nixpkgs.nixlore.dev> <90260.patch.fedd09a8aa2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90260#discussion_r442602142
X-GitHub-Login: cdepillabout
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

In general, I think @peti prefers these types of things to be done in a `fetchpatch`, so it is obvious when they are no longer needed (when the patch stops applying cleanly).

There should be a bunch of examples in this file of using `fetchpatch` to pull down patches from a given PR.

(Same for the `reflex-dom-core` thing below.)

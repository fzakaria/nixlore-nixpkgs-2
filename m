From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghcjs: init at 8.10.7
Date: Wed, 08 Sep 2021 05:58:26 +0000
Message-ID: <137066.rc704070912@nixpkgs.nixlore.dev>
In-Reply-To: <137066.patch.be7c76ae6419@nixpkgs.nixlore.dev>
References: <137066@nixpkgs.nixlore.dev> <137066.patch.be7c76ae6419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137066#discussion_r704070912
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -118602,6 +118602,24 @@ self: {
> [...]
> +       setupHaskellDepends = [ base Cabal directory filepath ];
> +       executableHaskellDepends = [ array base containers mtl ];
> +       testHaskellDepends = [ base process ];
> +       description = "Happy is a parser generator for Haskell";
> +       license = lib.licenses.bsd2;
> +       hydraPlatforms = lib.platforms.none;
> +     }) {};
> +

Maybe I just missed it, but did you add this by hand?

If so, you'll have to instead add it to `extra-packages` in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` and regenerate the Haskell package set.

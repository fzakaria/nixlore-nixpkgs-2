From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.polysemy-zoo: fix dependencies
Date: Wed, 07 Sep 2022 14:49:13 +0000
Message-ID: <190058.rc964943918@nixpkgs.nixlore.dev>
In-Reply-To: <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
References: <190058@nixpkgs.nixlore.dev> <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190058#discussion_r964943918
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -66763,6 +66763,25 @@ self: {
> [...]
> +         base binary deepseq ghc-prim hashable mtl semigroups transformers
> +         transformers-compat type-equality
> +       ];
> +       testHaskellDepends = [ base hspec ];
> +       testToolDepends = [ hspec-discover ];
> +       description = "Constraint manipulation";
> +       license = lib.licenses.bsd2;
> +     }) {};

You can generate this by adding it to:

https://github.com/NixOS/nixpkgs/blob/599582499c548c8ad7f95dc0b2cb4d276795abeb/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L97

and running `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`

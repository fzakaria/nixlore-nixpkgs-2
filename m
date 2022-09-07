From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.polysemy-zoo: fix dependencies
Date: Wed, 07 Sep 2022 14:52:56 +0000
Message-ID: <190058.rc964948409@nixpkgs.nixlore.dev>
In-Reply-To: <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
References: <190058@nixpkgs.nixlore.dev> <190058.patch.93c7eab278f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190058#discussion_r964948409
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -222242,19 +222261,18 @@ self: {
> [...]
>           ghc-prim hspec mtl polysemy polysemy-plugin random reflection
>           streaming text transformers
>         ];
>         testToolDepends = [ hspec-discover ];
>         description = "Experimental, user-contributed effects and interpreters for polysemy";
>         license = lib.licenses.bsd3;
>         hydraPlatforms = lib.platforms.none;
> -       broken = true;

In order to mark this as unbroken, you'll need to remove `polysemy-zoo` from the broken list in:

 https://github.com/NixOS/nixpkgs/blob/599582499c548c8ad7f95dc0b2cb4d276795abeb/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml

And then when you run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh` it should be marked unbroken.

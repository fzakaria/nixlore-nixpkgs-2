From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix ghcjs 8.6 [haskell-updates]
Date: Tue, 25 Aug 2020 00:35:15 +0000
Message-ID: <96193.rc476003547@nixpkgs.nixlore.dev>
In-Reply-To: <96193.patch.991527b16970@nixpkgs.nixlore.dev>
References: <96193@nixpkgs.nixlore.dev> <96193.patch.991527b16970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96193#discussion_r476003547
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -64,14 +64,15 @@ core-packages:
> [...]
>  # lost the next time `update-stackage.sh` runs.
>  default-package-overrides:
>    # This was only intended for ghc-7.0.4, and has very old deps, one hidden behind a flag
>    - MissingH ==1.4.2.0
>    # gi-gdkx11-4.x requires gtk-4.x, which is still under development and
>    # not yet available in Nixpkgs
>    - gi-gdkx11 < 4
> +  - shelly ==1.8.1

This shouldn't be here, but instead in the `extra-packages` section below.

We don't want to force the `haskellPackages.shelly` derivation to be version 1.8.1, but instead we want to generate a `haskellPackages.shelly_1_8_1` derivation in addition.

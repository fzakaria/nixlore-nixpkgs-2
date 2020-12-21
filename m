From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gitit: jailbreak
Date: Mon, 21 Dec 2020 04:14:57 +0000
Message-ID: <107274.rc546500496@nixpkgs.nixlore.dev>
In-Reply-To: <107274.patch.aeec13b5a436@nixpkgs.nixlore.dev>
References: <107274@nixpkgs.nixlore.dev> <107274.patch.aeec13b5a436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107274#discussion_r546500496
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1165,7 +1165,10 @@ self: super: {
>    cabal-install-parsers = dontCheck super.cabal-install-parsers;
>  
>    # gitit is unbroken in the latest release
> -  gitit = markUnbroken super.gitit;
> +  # version constraints break the build, so
> +  # we jailbreak until the next release
> +  # to avoid to add >= 4 patches
> +  gitit = doJailbreak (markUnbroken super.gitit);

Instead of using `markUnbroken` here, can you remove `gitit` from the list of broken packages in `configuration-hackage2nix.yaml`?  The `hackage-packages.nix` is regenerated everyday automatically, so as long as `gitit` is not in the list of broken packages, it will be regenerated without `broken = true;`.

Also, if you could link to an upstream issue about the incorrect version constraints, that would be helpful (so that the Haskell maintainers here in nixpkgs will know when the `doJailbreak` can be removed).  If this is already fixed upstream (and a release just needs to be made), then just leave the expected version number in a comment above this line about when you expect the `doJailbreak` can be removed.

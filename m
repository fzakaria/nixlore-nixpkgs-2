From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitit: init at 0.13.0.0
Date: Fri, 12 Jun 2020 15:10:34 +0000
Message-ID: <89795.rc439478625@nixpkgs.nixlore.dev>
In-Reply-To: <89795.rc436635142@nixpkgs.nixlore.dev>
References: <89795@nixpkgs.nixlore.dev> <89795.rc436635142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89795#discussion_r439478625
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1405,6 +1405,9 @@ self: super: {
>    # $HOME, which we don't have in our build sandbox.
>    cabal-install-parsers = dontCheck super.cabal-install-parsers;
>  
> +  # gitit is unbroken in the latest release
> +  gitit = markUnbroken super.gitit;

@Profpatsch I completely understand your frustration. But for this narrow use case it's actually really simple:

1. Confirm that package build succeeds, when broken flag is overriden.
2. Make a PR against the `haskell-updates` branch, where you remove the package from the array of broken packages in `configuration-hackage2nix.yaml`.
3. After merge wait for the daily `hackage-packages.nix` update, which removes the broken flag from the package and removes the flag which disables builds on hydra.
4. Every friday `haskell-updates` get's merged into master.

Bonus: You can do step 3. on your own in your merge request, but yeah, I think the documentation for that is a youtube video right now.

We really need to make sure all of this is easily discoverable documented.

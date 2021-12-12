From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Monadoro: remove from broken pkgs
Date: Sun, 12 Dec 2021 07:13:26 +0000
Message-ID: <150245.rc767233390@nixpkgs.nixlore.dev>
In-Reply-To: <150245.patch.cbfd6dfbdd1a@nixpkgs.nixlore.dev>
References: <150245@nixpkgs.nixlore.dev> <150245.patch.cbfd6dfbdd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150245#discussion_r767233390
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -13914,7 +13914,6 @@ self: {
>         description = "A minimalistic CLI Pomodoro timer";
>         license = lib.licenses.mit;
>         hydraPlatforms = lib.platforms.none;

Thanks! This basically looks good to me.

Here's a couple suggestions for future PRs:

- I'm guessing you manually edited this `hackage-packages.nix` file?  In general, this `hydraPlatforms` line also needs to be removed in order for Hydra to build your package.  You can do this by running `/maintainers/scripts/haskell/regenerate-hackage-packages.sh` instead of editing this file by hand.
- We generally only merge haskell-related PRs into the `haskell-updates` branch.  So in future PRs, make sure to base your PR on this branch.  I'll do this right now before merging in.
- Running ofborg yourself makes it a little easier for someone reviewing your PR to confirm that the package actually builds.

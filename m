From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackage.binary-search: unbreak
Date: Fri, 18 Sep 2020 06:40:19 +0000
Message-ID: <98196.rc490733553@nixpkgs.nixlore.dev>
In-Reply-To: <98196@nixpkgs.nixlore.dev>
References: <98196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98196#discussion_r490733553
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -40405,7 +40405,6 @@ self: {
>         description = "Binary and exponential searches";
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
> -       broken = true;

This file shouldn't be edited directly, but instead the `- binary-search` line should be removed from the `broken-packages` section of `pkgs/development/haskell-modules/configuration-hackage2nix.nix`.  Then `binary-search` will automatically be marked as non-broken the next time `pkgs/development/haskell-modules/hackage-packages.nix` is automatically regenerated.

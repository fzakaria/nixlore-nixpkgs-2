From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Tue, 14 Dec 2021 00:12:30 +0000
Message-ID: <148629.rc768219692@nixpkgs.nixlore.dev>
In-Reply-To: <148629.rc762507122@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev> <148629.rc762507122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r768219692
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2086,6 +2086,9 @@ EOT
>      network = self.network_3_1_2_5;
>    });
>  
> +  # Fixes build failure on ncurses-6.3
> +  ncurses = appendPatch ./patches/KEY_EVENT-ncurses-6.3.patch super.ncurses;

> Tom (current hackage:ncurses maintainer) said he will try to upload fixed version on hackage soon (maybe within weeks)

Oh, nice.  How did you know that Haskell ncurses had a new owner?  Looking at https://hackage.haskell.org/package/ncurses, I can't find anywhere that mentions a new owner.

> Would meta.broken = true be a sensible use for known-broken packages?

Yeah, that seems reasonable to me.  You could add `ncurses` to the package list in `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and then re-run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.  Ideally after rebasing this on the `haskell-updates` branch.

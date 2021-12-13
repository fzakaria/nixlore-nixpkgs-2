From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Mon, 13 Dec 2021 13:16:59 +0000
Message-ID: <148629.rc767747334@nixpkgs.nixlore.dev>
In-Reply-To: <148629.rc762507122@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev> <148629.rc762507122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r767747334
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

Oh, maybe you're not a Haskeller, but you were just fixing this because of the fallout from https://discourse.nixos.org/t/uncoming-ncurses-6-2-6-3-update/16169?  In my opinion, you can just ignore `haskellPackages.ncurses` for now, since it seems dead.

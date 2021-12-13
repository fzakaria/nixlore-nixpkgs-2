From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Mon, 13 Dec 2021 13:14:43 +0000
Message-ID: <148629.rc767745653@nixpkgs.nixlore.dev>
In-Reply-To: <148629.rc762507122@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev> <148629.rc762507122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r767745653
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

Hmm, that's unfortunate.

Are you using this Haskell `ncurses` package somewhere?  If so, it seems like forking it and taking it over on Hackage might be a better idea than carrying around a patch here in Nixpkgs:

- There haven't been any releases in 5 years.
- The upstream repo seems dead or gone.
- There hasn't even been a revision in 4 years.
- There aren't any (important) reverse deps: https://packdeps.haskellers.com/reverse/ncurses

Since it doesn't seem to have any users, would anyone really benefit from only fixing it here in Nixpkgs?  If there is someone who would benefit, wouldn't it be better to take it over on Hackage so that it could benefit the whole Hackage community?

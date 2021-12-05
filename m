From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Sun, 05 Dec 2021 10:29:51 +0000
Message-ID: <148629.rc762541521@nixpkgs.nixlore.dev>
In-Reply-To: <148629.rc762507122@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev> <148629.rc762507122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r762541521
X-GitHub-Login: trofi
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

I don't think there is a public repository or bug tracker for `hackage:ncurses`. Emailed John (former `hackage:ncurses` maintainer) and Tom (current `hackage:ncurses` maintainer) to see if we have any place to report it upstream.

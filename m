From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: make --use-substitutes/-s/--substitute-on-destination work with flakes
Date: Wed, 17 May 2023 23:05:11 +0000
Message-ID: <232459.rc1197145388@nixpkgs.nixlore.dev>
In-Reply-To: <232459.rc1197138038@nixpkgs.nixlore.dev>
References: <232459@nixpkgs.nixlore.dev> <232459.rc1197138038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232459#discussion_r1197145388
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -76,6 +77,7 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        --use-substitutes|-s)
>          copyClosureFlags+=("$i")
> +        copyFlags+=("-s")

Former is for `nix copy`, latter is for `nix-copy-closure`. I can't exactly reuse because `nix copy`'s flag is named differently. Technically I could move both to use the same array name and instead of using $i they will always use -s. What do you think? Both commands support -s as shorter for this functionality, the longer version for nix copy is --substitute-on-destination while for nix-copy-closure it's --use-substitutes.

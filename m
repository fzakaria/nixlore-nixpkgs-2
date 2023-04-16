From: "leon-barrett" <leon-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-disk-image: fix contents dir paths
Date: Sun, 16 Apr 2023 00:34:12 +0000
Message-ID: <226214.rc1167672442@nixpkgs.nixlore.dev>
In-Reply-To: <226214.rc1167590264@nixpkgs.nixlore.dev>
References: <226214@nixpkgs.nixlore.dev> <226214.rc1167590264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226214#discussion_r1167672442
X-GitHub-Login: leon-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -402,11 +402,13 @@ let format' = format; in let
> [...]
> -        if ! [ -e $root/$target ]; then
> -          rsync $rsync_flags $source $root/$target
> -        else
> +        if [ -e $root/$target ]; then
>            echo "duplicate entry $target -> $source"
>            exit 1
> +        elif [ -d $source ]; then
> +          rsync $rsync_flags $source/ $root/$target

Done.

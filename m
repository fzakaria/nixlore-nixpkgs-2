From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 05:55:54 +0000
Message-ID: <105910.rc873345398@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc583924479@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc583924479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873345398
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -463,7 +463,12 @@ if [ "$action" = list-generations ]; then
> [...]
>          fi
>  
> -        build_date="$(date --date="@$(stat "$generation_dir" --format=%W)" "+%a %F %T")"
> +        if [ -z "$json" ]; then
> +            build_date="$(date --date="@$(stat "$generation_dir" --format=%W)" "+%a %F %T")"
> +        else
> +            # jq automatically quotes the output => don't try to quote it in output!
> +            build_date="$(stat "$generation_dir" --format=%W | jq 'todate')"

I think using the dates from the flake would be also miss leading, because when you checkout an older branch in your nixos configuration flake than times can jump backwards.

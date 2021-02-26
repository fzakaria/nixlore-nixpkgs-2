From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 26 Feb 2021 21:21:02 +0000
Message-ID: <105910.rc583924479@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r583924479
X-GitHub-Login: miallo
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

I just saw that the `flake.lock` file uses the seconds instead of a human and machine readable ISO 8601 format. My initial Idea was to have it sortable and machine, as well as human readable. but since the raw output isn't made for human readability I would also be fine with the seconds.

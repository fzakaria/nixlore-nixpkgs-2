From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Fri, 05 Feb 2021 16:34:29 +0000
Message-ID: <105910.rc571095227@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r571095227
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -422,11 +425,45 @@ if [ "$action" = dry-build ]; then
>      extraBuildFlags+=(--dry-run)
>  fi
>  
> +if [ "$action" = list-generations ]; then
> +    generation_from_dir() {
> +        generation_dir="$1"
> +        generation_base="$(basename "$generation_dir")" # Has the format "system-123-link" for generation 123
> +        echo "$generation_base" | grep -Po '\d+' # pass on only the digits

This does not work with `-p test1` => extract numbers between dashes instead of just numbers

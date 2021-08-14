From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 14 Aug 2021 09:48:43 +0000
Message-ID: <105910.rc688909117@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r688909117
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -451,6 +455,80 @@ if [ "$action" = dry-build ]; then
> [...]
> +
> +    generation_from_dir() {
> +        generation_dir="$1"
> +        generation_base="$(basename "$generation_dir")" # Has the format "system-123-link" for generation 123
> +        no_link_gen="${generation_base%-link}"  # remove the "-link"
> +        echo ${no_link_gen##*-} # remove everything before the last dash
> +    }
> +    describe_generation(){

In a different programming language I would much rather have this function generic and then have a transform, depending on if the output is `json` or not. Only I don't know how to do this in bash...

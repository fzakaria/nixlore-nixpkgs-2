From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 16 Jan 2021 14:42:48 +0000
Message-ID: <105910.rc558910119@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r558910119
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -440,17 +441,18 @@ if [ "$action" = list-generations ]; then
> [...]
> +    declare -a description
>      for generation_dir in /nix/var/nix/profiles/system-*-link ; do
> -        description="$description\n$(describe_generation "$generation_dir")"
> +        description+=("$(describe_generation "$generation_dir")")
>      done
> -    current_generation="$(generation_from_dir $(readlink /nix/var/nix/profiles/system))"
> -    echo -e "$description" |
> -        sed 's/^\<'"$current_generation"'\>.*/&  (current)/' | # add current generation tag to line

I also removed the `sed` in favour of the `describe_generation` echoing the "(current)", because I think it is much more obvious what hapens

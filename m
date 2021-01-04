From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 04 Jan 2021 21:01:17 +0000
Message-ID: <105910.rc551566438@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r551566438
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -422,11 +426,43 @@ if [ "$action" = dry-build ]; then
> [...]
> +        build_date="$(date --date="@$(stat "$generation_dir" --format=%W)" "+%a %F %T")"
> +
> +        echo "$generation,$nixos_version,$kernel_version,$build_date"
> +    }
> +
> +    description=""
> +    for generation_dir in /nix/var/nix/profiles/system-*-link ; do
> +        description="$description\n$(describe_generation "$generation_dir")"

I don't particularly like this, but I don't know how to do this in a nicer way...

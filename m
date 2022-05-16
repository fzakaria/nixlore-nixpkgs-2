From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 05:38:38 +0000
Message-ID: <105910.rc873337908@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc873193221@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc873193221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873337908
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -503,11 +516,85 @@ if [ "$action" = dry-build ]; then
> [...]
> +    find "$(dirname "$profile")" -regex "$profile-[0-9]+-link" |
> +        sort -rg |
> +        while read -r generation_dir; do
> +            describe_generation "$generation_dir"
> +        done |
> +        if [ -z "$json" ]; then
> +            column --separator "," --table --table-columns "Generation,Build-date,NixOS version,Kernel,Configuration Revision" |
> +                ${PAGER:less}

I don't think so. Better to fallback to cat.

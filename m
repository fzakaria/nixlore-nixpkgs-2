From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Tue, 05 Dec 2023 20:14:05 +0000
Message-ID: <105910.rc1416229307@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1414586478@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1414586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1416229307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -68,6 +69,14 @@ while [ "$#" -gt 0 ]; do
>        --rollback)
>          rollback=1
>          ;;
> +      --generation)
> +        if [ $# -eq 0 ]; then
> +            log "Must provide a generation number"
> +            log "Usage: \`$(basename "$0") ${action:-switch} --generation <NUMBER>'"

but if I want to switch to an older generation, why does it start to build the current config file from disk which might be newer than the current generation?

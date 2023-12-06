From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Wed, 06 Dec 2023 06:59:34 +0000
Message-ID: <105910.rc1416758581@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc1414586478@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc1414586478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r1416758581
X-GitHub-Login: xaverdh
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

well the script (re)executes itself https://github.com/NixOS/nixpkgs/blob/1860f2ab371659d417f30e9f32e242c6ce5928a5/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L405C68-L405C75, so maybe that is why it starts building?

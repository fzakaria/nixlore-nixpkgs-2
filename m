From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Wed, 02 Sep 2020 02:32:39 +0000
Message-ID: <95194.rc481568329@nixpkgs.nixlore.dev>
In-Reply-To: <95194.rc479812408@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev> <95194.rc479812408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#discussion_r481568329
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -92,7 +108,20 @@ if [[ ${NIXOS_CONFIG:0:1} != / ]]; then
> [...]
>  
> -if [[ ! -e $NIXOS_CONFIG && -z $system ]]; then
> +if [[ -n $flake ]]; then
> +    if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
> +       flake="${BASH_REMATCH[1]}"
> +       flakeAttr="${BASH_REMATCH[2]}"
> +    fi
> +    flakeAttr="nixosConfigurations.\"$flakeAttr\""

`nixos-rebuild` fallbacks to the host's hostname but since it does not seem pertinent for `nixos-install` I've added an exit with an help message.

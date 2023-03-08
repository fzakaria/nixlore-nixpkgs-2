From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: follow symlink in --flake option
Date: Wed, 08 Mar 2023 22:42:29 +0000
Message-ID: <201493.rc1130156676@nixpkgs.nixlore.dev>
In-Reply-To: <201493.rc1130104622@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev> <201493.rc1130104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493#discussion_r1130156676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -369,6 +369,11 @@ if [[ -n $flake ]]; then
>      else
>          flakeAttr="nixosConfigurations.\"$flakeAttr\""
>      fi
> +
> +    # Follow symlink if local path
> +    if [[ -e $flake ]] then
> +        flake="$(readlink -f $flake)"
> +    fi

We could set `flake="/etc/nixos"` there. Then single `readline` would suffice here. Though ideally, we would fix Nix to support building flakes using symlink paths. Maybe it would deserve a TODO comment linking https://github.com/NixOS/nix/issues/8013 here so that we know we can drop this once it is resolved.

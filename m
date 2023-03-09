From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: follow symlink in --flake option
Date: Thu, 09 Mar 2023 09:55:53 +0000
Message-ID: <201493.rc1130744531@nixpkgs.nixlore.dev>
In-Reply-To: <201493.rc1130104622@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev> <201493.rc1130104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493#discussion_r1130744531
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

Passing `/etc/nixos/flake.nix` to `--flake` argument is just wrong.  `--flake` expects a flake “URI”, which can be a path to a directory containing `flake.nix`. Passing it a file is not expected – though, it may still work with a warning “path '…/flake.nix' does not contain a 'flake.nix', searching up”.

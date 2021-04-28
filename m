From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 11:20:27 +0000
Message-ID: <120965.rc622078787@nixpkgs.nixlore.dev>
In-Reply-To: <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.patch.1c31f8db6ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r622078787
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/lxd/lxd-image.nix b/nixos/maintainers/scripts/lxd/lxd-image.nix
> @@ -0,0 +1,34 @@
> [...]
> +  system.activationScripts.config = ''
> +    if [ ! -e /etc/nixos/configuration.nix ]; then
> +      mkdir -p /etc/nixos
> +      cat ${./lxd-image-inner.nix} > /etc/nixos/configuration.nix
> +    fi
> +  '';
> +
> +  # Make lxc exec work properly

can lxc fall back to a `/bin/sh` for `lxc exec` if it doesn't find `/bin/bash`? That'd probably even be applicable upstream.

From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Tue, 19 Oct 2021 15:38:33 +0000
Message-ID: <120965.rc732001120@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc622078787@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc622078787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r732001120
X-GitHub-Login: mkg20001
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

What still won't work is using commands without an absolute path as lxd doesn't look in /run/current-system/sw/bin

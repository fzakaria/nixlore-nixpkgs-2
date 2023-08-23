From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Wed, 23 Aug 2023 09:04:12 +0000
Message-ID: <249502.rc1302715441@nixpkgs.nixlore.dev>
In-Reply-To: <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev> <249502.patch.8b5b7def9153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#discussion_r1302715441
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
> @@ -3,18 +3,125 @@
> [...]
> +    fi
> +  '';
> +
> +  restarterScript = pkgs.writeShellScript "post-start-restarter" ''
> +    set -euo pipefail
> +    if test -e "$STATE_DIRECTORY/.needs_restart"; then
> +      rm -f "$STATE_DIRECTORY/.needs_restart"
> +      systemctl restart influxdb2

It does not feel like correct running sytemctl in systemd units.

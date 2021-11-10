From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music-gtk: init at 1.2.2
Date: Wed, 10 Nov 2021 10:20:44 +0000
Message-ID: <145320.rc746447512@nixpkgs.nixlore.dev>
In-Reply-To: <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
References: <145320@nixpkgs.nixlore.dev> <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145320#discussion_r746447512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/update-cargo-lock.sh b/pkgs/applications/audio/netease-cloud-music-gtk/update-cargo-lock.sh
> @@ -0,0 +1,20 @@
> [...]
> +#!nix-shell -i bash -p coreutils ripgrep git cargo
> +
> +# Ref: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/audio/netease-music-tui/update-cargo-lock.sh
> +
> +set -eu -vx
> +
> +here=$PWD
> +version=$(cat default.nix | rg '^  version = "' | cut -d '"' -f 2)

Please use normal grep. Also grep/rg can directly read a file, no need to cat pipe it.

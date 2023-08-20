From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: init at 0.1.158
Date: Sun, 20 Aug 2023 15:17:08 +0000
Message-ID: <249843.rc1299394137@nixpkgs.nixlore.dev>
In-Reply-To: <249843.rc1299391130@nixpkgs.nixlore.dev>
References: <249843@nixpkgs.nixlore.dev> <249843.rc1299391130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249843#discussion_r1299394137
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/update.sh b/pkgs/applications/audio/openutau/update.sh
> @@ -0,0 +1,43 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash curl nix jq common-updater-scripts
> +
> +set -euo pipefail
> +
> +nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"

Yeah it would work for any git repo this package lives in with a similar default.nix entrypoint. I actually use it from my own repo. But I just say "nixpkgs" to reduce confusion in these scripts (this is mostly copied from other packages I have that aren't yet supported by nix-update)

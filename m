From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Mon, 01 Nov 2021 14:49:16 +0000
Message-ID: <141296.rc740271704@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124302@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r740271704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/update.sh b/pkgs/misc/emulators/rpcs3/update.sh
> @@ -0,0 +1,34 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p gnused jq nix-prefetch-git git
> +
> +set -eou pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +if [ ! "$(basename $ROOT)" = "rpcs3" ] || [ ! -f "$ROOT/default.nix" ]; then

That is probably specific to vscodium.

> [[ and ]] are bashisms, and I want to keep them out.

Why? NixOS uses bash everywhere and there is no real advantage of not using it. Also bashisms especially new test make your life with shell much easier and prevents many common errors.

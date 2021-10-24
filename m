From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Sun, 24 Oct 2021 14:19:12 +0000
Message-ID: <141296.rc735125730@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124302@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r735125730
X-GitHub-Login: vs49688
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

I based it off https://github.com/NixOS/nixpkgs/blob/ef0b6f56d0b43caaebb85100f002581582a52c69/pkgs/applications/editors/vscode/update-vscodium.sh#L12, so it should?

`[[` and `]]` are bashisms, and I want to keep them out.

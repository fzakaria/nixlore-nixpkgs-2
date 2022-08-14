From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yuzu-{ea,mainline}: {2901,1131} -> {2907,1137}
Date: Sun, 14 Aug 2022 18:55:20 +0000
Message-ID: <186683.rc945329551@nixpkgs.nixlore.dev>
In-Reply-To: <186683.patch.3435f469ecf0@nixpkgs.nixlore.dev>
References: <186683@nixpkgs.nixlore.dev> <186683.patch.3435f469ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186683#discussion_r945329551
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/update.sh b/pkgs/applications/emulators/yuzu/update.sh
> @@ -1,84 +1,109 @@
> [...]
> +#! nix-shell -I nixpkgs=./. -i bash -p nix nix-prefetch-git coreutils curl jq gnused
>  
> -set -e
> +set -euo pipefail
>  
>  # Will be replaced with the actual branch when running this from passthru.updateScript
>  BRANCH="@branch@"
> +DEFAULT_NIX="./pkgs/applications/emulators/yuzu/default.nix"

Maybe this could refer to the path relative to the location of the script (e.g, `"$(dirname "$(readlink -f "$0")")"`).

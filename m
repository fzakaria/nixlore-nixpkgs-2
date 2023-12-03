From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 19:03:36 +0000
Message-ID: <243238.rc1413183959@nixpkgs.nixlore.dev>
In-Reply-To: <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev> <243238.patch.4545b437755a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#discussion_r1413183959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/update.sh b/pkgs/applications/audio/famistudio/update.sh
> @@ -0,0 +1,22 @@
> [...]
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +set -eo pipefail
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +deps_file="$(realpath "./deps.nix")"
> +
> +new_version="$(curl -s "https://api.github.com/repos/BleuBleu/FamiStudio/releases?per_page=1" | jq -r '.[0].tag_name')"

This should optionally take a GITHUB_TOKEN to bypass rate limiting.

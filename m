From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Fri, 24 Mar 2023 19:58:47 +0000
Message-ID: <222939.rc1148003628@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148003628
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/update.sh b/pkgs/servers/draupnir/update.sh
> @@ -0,0 +1,30 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts nodePackages.node2nix gnused nix coreutils jq yarn yarn2nix
> +
> +set -euo pipefail
> +
> +echo "Getting versions..."
> +latestVersion="$(curl -s "https://api.github.com/repos/Gnuxie/Draupnir/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"

Not by any means essential, but you could use `jq -r '.[0].tag_name | lstrimstr("v")'` and avoid the `sed`.

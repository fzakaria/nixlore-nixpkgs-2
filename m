From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haste-server: init at 3dcc43578b99dbafac35dece9d774ff2af39e8d0
Date: Mon, 07 Mar 2022 12:10:53 +0000
Message-ID: <162509.rc820645661@nixpkgs.nixlore.dev>
In-Reply-To: <162509.patch.442ced61547e@nixpkgs.nixlore.dev>
References: <162509@nixpkgs.nixlore.dev> <162509.patch.442ced61547e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162509#discussion_r820645661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/haste-server/update.sh b/pkgs/servers/haste-server/update.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts nodePackages.node2nix gnused nix coreutils jq
> +
> +set -euo pipefail
> +
> +latestVersion="$(curl -s "https://api.github.com/repos/toptal/haste-server/commits?per_page=1" | jq -r ".[0].sha")"

This should optional take GITHUB_TOKEN.

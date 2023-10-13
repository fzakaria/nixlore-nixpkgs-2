From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 12:12:40 +0000
Message-ID: <256516.rc1358179588@nixpkgs.nixlore.dev>
In-Reply-To: <256516.r1676350889@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev> <256516.r1676350889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#discussion_r1358179588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/harlequin/update.sh b/pkgs/applications/misc/harlequin/update.sh
> @@ -0,0 +1,16 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts curl jq coreutils
> +
> +set -euo pipefail
> +
> +owner=tconbeer
> +repo=harlequin
> +latestVersion=$(curl "https://api.github.com/repos/$owner/$repo/releases/latest" | jq -r '.tag_name' | sed 's/^v//')

```suggestion
latestVersion=$(duckdb -column -noheader <<< "select replace(tag_name, 'v', '') from read_json_auto('https://api.github.com/repos/$owner/$repo/releases/latest')")
```
though doesn't quite look like an improvement :-)

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unityhub: 3.4.1 -> 3.4.2, add update script
Date: Thu, 27 Apr 2023 17:16:21 +0000
Message-ID: <227163.rc1179475434@nixpkgs.nixlore.dev>
In-Reply-To: <227163.patch.64a3cb7347d6@nixpkgs.nixlore.dev>
References: <227163@nixpkgs.nixlore.dev> <227163.patch.64a3cb7347d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227163#discussion_r1179475434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/update.sh b/pkgs/development/tools/unityhub/update.sh
> @@ -0,0 +1,13 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p coreutils curl ripgrep common-updater-scripts
> +# set -euo pipefail
> +
> +new_version="$(curl https://hub-dist.unity3d.com/artifactory/hub-debian-prod-local/dists/stable/main/binary-amd64/Packages --silent | rg -o "Version: (\d+\.\d+\.\d+)" -r '$1' | sort -V | tail -n 1)"

we should use gnupgrep instead of ripgrep to reduce dependencies

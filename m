From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Sat, 01 Jan 2022 13:24:50 +0000
Message-ID: <150898.rc777109395@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r777109395
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,92 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl crystal2nix jq git gnused nix nix-prefetch-git nix-update
> +invidious_git='/var/tmp/invidious.git'
> +
> +set -euo pipefail
> +

I think this should explicitly change the directory to the root of the package, because otherwise `nix-shell maintainers/scripts/update.nix --argstr package invidious` fails.

```suggestion
cd "$(dirname "${BASH_SOURCE[0]}")"

```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 01 Oct 2021 09:11:26 +0000
Message-ID: <139887.rc720081179@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r720081179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/update.sh b/pkgs/applications/editors/rstudio/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-update yarn2nix
> +
> +set -euo pipefail
> +
> +nixpkgsTop="$(git rev-parse --show-toplevel)"
> +rstudioDir="$nixpkgsTop/pkgs/applications/editors/rstudio"

I'd use this script's directory as the `rstudioDir`, with:

```
dirname="$(dirname "$0")"
```

It'll work for a nixpkgs from a tarball and not from a git checkout.

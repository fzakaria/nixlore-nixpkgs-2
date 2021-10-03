From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Sun, 03 Oct 2021 18:47:01 +0000
Message-ID: <139887.rc720870307@nixpkgs.nixlore.dev>
In-Reply-To: <139887.rc720105564@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.rc720105564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r720870307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/update.sh b/pkgs/applications/editors/rstudio/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +#!nix-shell -i bash -p nix-update yarn2nix
> +
> +set -euo pipefail
> +
> +nixpkgsTop="$(git rev-parse --show-toplevel)"
> +rstudioDir="$nixpkgsTop/pkgs/applications/editors/rstudio"
> +
> +nix-update rstudio

@Artturin Perhaps this will work for us, at least until they'll make a major change in their website:

```sh
curl --silent 'https://www.rstudio.com/products/rstudio/download/' | pup ':parent-of(h3:contains("Source Code")) > a  > attr{href}' | awk -F/ '{gsub(/^v/, "", $NF); print $NF}'
```

Of course there should be somekind of a check that the version found there is not empty.

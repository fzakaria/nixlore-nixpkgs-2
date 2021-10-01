From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 01 Oct 2021 09:46:09 +0000
Message-ID: <139887.rc720105564@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r720105564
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

You can grab the latest rstudio version with GitHub's API with

```sh
version=$(curl --silent https://api.github.com/repos/rstudio/rstudio/releases/latest | jq --raw-output '.tag_name')
```

And not use `nix-update`, but write the sha256 of the src to an external file and read it in the `default.nix` expression with:

```
nix shell nixpkgs#nix-prefetch-git -c nix-prefetch-git https://github.com/rstudio/rstudio --rev ${version} > $dirname/sha256
```

What's interesting though, is that the `curl` command above doesn't list any [published releases](https://stackoverflow.com/a/26146274/4935114), and using:

```
curl --silent https://api.github.com/repos/rstudio/rstudio/tags | jq '.[0]'
```

Doesn't return the newest tag with the new version scheme, has't yet figure out why..

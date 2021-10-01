From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 01 Oct 2021 09:46:42 +0000
Message-ID: <139887.rc720105960@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r720105960
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/update.sh b/pkgs/applications/editors/rstudio/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +set -euo pipefail
> +
> +nixpkgsTop="$(git rev-parse --show-toplevel)"
> +rstudioDir="$nixpkgsTop/pkgs/applications/editors/rstudio"
> +
> +nix-update rstudio
> +
> +rstudioVer="$(nix-build -A rstudio.version --no-out-link)"

This can be removed if you'd use

```nix
  version = lib.fileContents ./version;
```

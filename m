From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sun, 13 Nov 2022 22:37:25 +0000
Message-ID: <193682.rc1020975780@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1020975780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/update.sh b/pkgs/development/tools/marksman/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +shopt -s inherit_errexit
> +
> +version=$(curl -s https://api.github.com/repos/artempyanykh/marksman/releases/latest | jq -r .tag_name)
> +old_version=${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --eval -A marksman.version | jq -r)}

```suggestion
old_version=$(nix-instantiate --eval -A marksman.version | jq -r)
```

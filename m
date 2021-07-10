From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix generate.sh failing on path with space
Date: Sat, 10 Jul 2021 00:52:36 +0000
Message-ID: <129765.rc667266946@nixpkgs.nixlore.dev>
In-Reply-To: <129765.patch.1ec09ca60a4a@nixpkgs.nixlore.dev>
References: <129765@nixpkgs.nixlore.dev> <129765.patch.1ec09ca60a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129765#discussion_r667266946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
> @@ -3,7 +3,7 @@ set -eu -o pipefail
>  
>  DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
>  node2nix=$(nix-build ../../.. -A nodePackages.node2nix)
> -cd ${DIR}
> +cd "${DIR}"

```suggestion
cd "$DIR"
```

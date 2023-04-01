From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.18.4 -> 0.19.1
Date: Sat, 01 Apr 2023 22:43:15 +0000
Message-ID: <224152.rc1155191142@nixpkgs.nixlore.dev>
In-Reply-To: <224152.patch.42ca62eb014f@nixpkgs.nixlore.dev>
References: <224152@nixpkgs.nixlore.dev> <224152.patch.42ca62eb014f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224152#discussion_r1155191142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/updater.sh b/pkgs/servers/sunshine/updater.sh
> @@ -0,0 +1,24 @@
> [...]
> +
> +set -euo pipefail
> +pushd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +owner="LizardByte"
> +repo="sunshine"
> +version=`curl -s "https://api.github.com/repos/$owner/$repo/tags" | jq -r .[0].name | grep -oP "^v\K.*"`
> +url="https://raw.githubusercontent.com/$owner/$repo/v$version/"

```suggestion
version=$(curl -s "https://api.github.com/repos/LizardByte/sunshine/tags" | jq -r .[0].name | grep -oP "^v\K.*")
url="https://raw.githubusercontent.com/LizardByte/sunshine/v$version/"
```

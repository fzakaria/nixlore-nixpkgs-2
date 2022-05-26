From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.5.1 -> 1.5.3
Date: Thu, 26 May 2022 21:57:15 +0000
Message-ID: <174803.rc883113527@nixpkgs.nixlore.dev>
In-Reply-To: <174803.patch.2e0c027ee32a@nixpkgs.nixlore.dev>
References: <174803@nixpkgs.nixlore.dev> <174803.patch.2e0c027ee32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174803#discussion_r883113527
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nbxplorer/util/update-common.sh b/pkgs/applications/blockchains/nbxplorer/util/update-common.sh
> @@ -1,11 +1,13 @@
> [...]
> +#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_6 git gnupg nixFlakes
>  set -euo pipefail
>  
>  # This script uses the following env vars:
>  # getVersionFromTags
>  # refetch
>  
> +trap 'echo "Error at ${BASH_SOURCE[0]}:$LINENO"' ERRd

```suggestion
trap 'echo "Error at ${BASH_SOURCE[0]}:$LINENO"' ERR
```

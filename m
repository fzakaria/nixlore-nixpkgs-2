From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Thu, 07 Jul 2022 20:28:37 +0000
Message-ID: <176701.rc916255783@nixpkgs.nixlore.dev>
In-Reply-To: <176701.patch.1526a1b04145@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.patch.1526a1b04145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r916255783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/update.sh b/pkgs/servers/adguardhome/update.sh
> @@ -8,15 +8,21 @@ set -euo pipefail
> [...]
> -latest_release=$(curl --silent https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest)
> +latest_release=$(curl --silent "https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest")
>  version=$(jq -r '.tag_name' <<<"$latest_release")
> 
>  echo "got version $version"
> 
> +schema_version=$(curl --silent "https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/${version}/internal/home/upgrade.go" \
> +                     | grep -Po '(?<=const currentSchemaVersion = )[[:digit:]]+$')

```suggestion
schema_version=$(curl --silent "https://raw.githubusercontent.com/AdguardTeam/AdGuardHome/${version}/internal/home/upgrade.go" \
    | grep -Po '(?<=const currentSchemaVersion = )[[:digit:]]+$')
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 13:43:05 +0000
Message-ID: <124026.rc637405661@nixpkgs.nixlore.dev>
In-Reply-To: <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev> <124026.patch.12c6592208ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r637405661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/update.sh b/pkgs/servers/adguardhome/update.sh
> @@ -0,0 +1,37 @@
> [...]
> +systems[darwin_amd64]=x86_64-darwin
> +
> +echo 'fetchurl:' > "$bins"
> +echo '{'        >> "$bins"
> +
> +for asset in $(curl --silent https://api.github.com/repos/AdguardTeam/AdGuardHome/releases/latest | jq -c '.assets[]') ; do
> +    url="$(jq -r '.browser_download_url' <<< "$asset")"
> +    adg_system="$(egrep -o '(darwin|linux)_(386|amd64|arm64)' <<< "$url" || echo -n)"

```suggestion
    adg_system="$(grep -Eo '(darwin|linux)_(386|amd64|arm64)' <<< "$url" || echo -n)"
```

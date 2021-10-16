From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch-kde-qt.sh: use mirrorlist files to get sha256 sums
Date: Sat, 16 Oct 2021 16:30:13 +0000
Message-ID: <141876.rc730284021@nixpkgs.nixlore.dev>
In-Reply-To: <141876.patch.c0329a2010eb@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev> <141876.patch.c0329a2010eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876#discussion_r730284021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
> @@ -14,16 +14,27 @@ fi
> [...]
> +# use mirrorlist files to get sha256 sums
> +# patch WGET_ARGS from nixpkgs/pkgs/development/libraries/qt-6/6.2/fetch.sh etc
> +[ "${WGET_ARGS[-1]}" = '*.tar.xz' ] && WGET_ARGS[-1]='*.tar.xz.mirrorlist'
> +
> +# debug
> +echo "running wget in 5 seconds ..."
> +echo wget -nH -r -c --no-parent "${WGET_ARGS[@]}"
> +sleep 5

```suggestion
echo wget -nH -r -c --no-parent "${WGET_ARGS[@]}"
```

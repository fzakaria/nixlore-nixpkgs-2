From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 03:00:57 +0000
Message-ID: <161985.rc815550608@nixpkgs.nixlore.dev>
In-Reply-To: <161985.rc815549049@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.rc815549049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815550608
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -176,8 +193,8 @@ let
>          if [ -n "$subPackages" ]; then
>            echo "$subPackages" | sed "s,\(^\| \),\1$goPackagePath/,g"
>          else
> -          pushd "$NIX_BUILD_TOP/go/src" >/dev/null
> -          find "$goPackagePath" -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort | uniq
> +          pushd "$NIX_BUILD_TOP/go/src/$goPackagePath" >/dev/null
> +          find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique

Will do.

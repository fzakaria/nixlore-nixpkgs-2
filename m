From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 02:54:39 +0000
Message-ID: <161985.rc815549049@nixpkgs.nixlore.dev>
In-Reply-To: <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815549049
X-GitHub-Login: zowoq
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

This is an unrelated change, please open a separate PR for this.

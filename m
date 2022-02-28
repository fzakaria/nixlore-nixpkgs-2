From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Mon, 28 Feb 2022 02:00:43 +0000
Message-ID: <161985.rc815535174@nixpkgs.nixlore.dev>
In-Reply-To: <161985.rc815388791@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.rc815388791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815535174
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -171,13 +177,24 @@ let
> [...]
> +      exclude='\(/_\|examples\|Godeps\|testdata'
> +      if [[ -n "$excludedPackages" ]]; then
> +        IFS=' ' read -r -a excludedArr <<<$excludedPackages
> +        if ((''${#excludedArr[@]} > 1)); then
> +          printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
> +          excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
> +          exclude+='\\|'"$excludedAlternates"
> +        else

yes indeed, will update

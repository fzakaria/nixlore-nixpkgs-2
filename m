From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Go: Better subPackages and excludedPackages
Date: Sun, 27 Feb 2022 05:03:04 +0000
Message-ID: <161985.rc815388791@nixpkgs.nixlore.dev>
In-Reply-To: <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
References: <161985@nixpkgs.nixlore.dev> <161985.patch.c8c1d1da9d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161985#discussion_r815388791
X-GitHub-Login: zowoq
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

Does this need an if/else or can we do this?
```
      exclude='\(/_\|examples\|Godeps\|testdata'
      if [[ -n "$excludedPackages" ]]; then
        IFS=' ' read -r -a excludedArr <<<$excludedPackages
        printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
        excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
        exclude+='\\|'"$excludedAlternates"
      fi
      exclude+='\)'
```

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: disable failing tests on darwin
Date: Wed, 17 Mar 2021 04:45:37 +0000
Message-ID: <116579.rc595709448@nixpkgs.nixlore.dev>
In-Reply-To: <116579.patch.637cb7b415e5@nixpkgs.nixlore.dev>
References: <116579@nixpkgs.nixlore.dev> <116579.patch.637cb7b415e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116579#discussion_r595709448
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -33,6 +36,26 @@ stdenv.mkDerivation {
> [...]
> +  #
> +  # Upstream issue to track:
> +  # * https://github.com/Reference-LAPACK/lapack/issues/440
> +  ctestArgs = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-E '^(CBLAS-(x[sdcz]cblat[23]))$'";
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${ctestArgs}

```suggestion
    ctest $ctestArgs
```
This plays nice with `overrideAttrs` and doesn't require `rec`

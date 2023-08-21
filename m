From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Mon, 21 Aug 2023 03:23:00 +0000
Message-ID: <250261.rc1299552100@nixpkgs.nixlore.dev>
In-Reply-To: <250261.rc1299278308@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev> <250261.rc1299278308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261#discussion_r1299552100
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
> @@ -47,6 +58,14 @@ buildPythonPackage rec {
>      rm -rf ./ml_dtypes
>    '';
>  
> +  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    # These tests have expected RuntimeWarning: invalid value encountered in cast
> +    # that have not been ignored yet upstream

yeah let's either fix on our end or report upstream and link to the upstream issue in a code comment

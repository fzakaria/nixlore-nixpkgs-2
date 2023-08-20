From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Sun, 20 Aug 2023 19:12:20 +0000
Message-ID: <250261.rc1299423066@nixpkgs.nixlore.dev>
In-Reply-To: <250261.rc1299278308@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev> <250261.rc1299278308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261#discussion_r1299423066
X-GitHub-Login: tjni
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

I haven't found the time to research exactly if this is still an upstream issue or our issue. (https://github.com/jax-ml/ml_dtypes/pull/11 in v0.2.0 looks like it's supposed to fix these, but it doesn't.) I will try to find time to do this.

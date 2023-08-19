From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.ml-dtypes: unpin build dependencies
Date: Sat, 19 Aug 2023 23:17:25 +0000
Message-ID: <250261.rc1299278308@nixpkgs.nixlore.dev>
In-Reply-To: <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
References: <250261@nixpkgs.nixlore.dev> <250261.patch.5b7aa076a5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250261#discussion_r1299278308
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

what's the upstream issue tracking this? let's make sure to link to it

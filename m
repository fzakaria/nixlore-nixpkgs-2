From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: proper fix for Werror misdetection bug
Date: Wed, 15 Sep 2021 18:32:07 +0000
Message-ID: <133446.rc709470932@nixpkgs.nixlore.dev>
In-Reply-To: <133446.rc707892374@nixpkgs.nixlore.dev>
References: <133446@nixpkgs.nixlore.dev> <133446.rc707892374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133446#discussion_r709470932
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -50,7 +51,13 @@ in buildPythonPackage rec {
> [...]
>    };
>  
> -  patches = lib.optionals python.hasDistutilsCxxPatch [
> +  patches = [
> +    # fix https://github.com/numpy/numpy/issues/19624
> +    (fetchpatch {
> +      url = "https://github.com/numpy/numpy/commit/ae279066d6bd253e8675428fac8946938b8d48d9.diff";
> +      sha256 = "sha256-q8SoF/pMzLI4zYCx2YAZzR31cARlZXerNnBSevBO5pE=";

Oh we should add `hash` support to fetchpatch then

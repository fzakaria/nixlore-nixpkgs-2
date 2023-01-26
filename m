From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Thu, 26 Jan 2023 07:04:22 +0000
Message-ID: <212602.rc1087489062@nixpkgs.nixlore.dev>
In-Reply-To: <212602.rc1087414248@nixpkgs.nixlore.dev>
References: <212602@nixpkgs.nixlore.dev> <212602.rc1087414248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602#discussion_r1087489062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -46,6 +48,11 @@ buildPythonPackage rec {
>        --replace "charset-normalizer >=2.0, < 3.0" "charset-normalizer >=2.0, < 4.0"
>    '';
> 
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

The wheel package is always needed to make a wheel. Maybe we get away with it because pip that we instruct to build the wheel brings it in. I don't know anymore.

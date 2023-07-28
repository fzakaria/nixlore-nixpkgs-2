From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: unvendor llhttp
Date: Fri, 28 Jul 2023 09:03:33 +0000
Message-ID: <244541.rc1277301059@nixpkgs.nixlore.dev>
In-Reply-To: <244541.patch.647fc30a10ac@nixpkgs.nixlore.dev>
References: <244541@nixpkgs.nixlore.dev> <244541.patch.647fc30a10ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244541#discussion_r1277301059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -53,12 +62,21 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      sed -i '/--cov/d' setup.cfg
> +
> +    rm -r vendor
> +    patchShebangs tools
> +    touch .git

we should comment why this is needed

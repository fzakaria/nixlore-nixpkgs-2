From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.worldengine fix
Date: Wed, 16 Aug 2023 12:56:28 +0000
Message-ID: <248573.rc1295854339@nixpkgs.nixlore.dev>
In-Reply-To: <248573.rc1295485814@nixpkgs.nixlore.dev>
References: <248573@nixpkgs.nixlore.dev> <248573.rc1295485814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248573#discussion_r1295854339
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyplatec/default.nix b/pkgs/development/python-modules/pyplatec/default.nix
> @@ -13,11 +13,14 @@ buildPythonPackage rec {
>      sha256 = "0kqx33flcrrlipccmqs78d14pj5749bp85b6k5fgaq2c7yzz02jg";
>    };
>  
> +  patches = [
> +    ./flags.patch
> +  ];

I copied the way the old versions did it, not sure why they removed the flag, but env.NIX_CFLAGS_COMPILE works too so I changed the fix. But the build failure doesn't seem to be GCC specific (it breaks C++17 rules) so I didn't make it optional.

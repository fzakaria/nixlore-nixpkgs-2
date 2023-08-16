From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.worldengine fix
Date: Wed, 16 Aug 2023 07:25:35 +0000
Message-ID: <248573.rc1295485814@nixpkgs.nixlore.dev>
In-Reply-To: <248573.patch.4d4f4546e55b@nixpkgs.nixlore.dev>
References: <248573@nixpkgs.nixlore.dev> <248573.patch.4d4f4546e55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248573#discussion_r1295485814
X-GitHub-Login: natsukium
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

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=c++11";
```
How about using `NIX_CFLAGS_COMPILE`?

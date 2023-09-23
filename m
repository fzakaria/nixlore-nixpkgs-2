From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.6 -> 2.0.0
Date: Sat, 23 Sep 2023 14:47:35 +0000
Message-ID: <255061.rc1335022061@nixpkgs.nixlore.dev>
In-Reply-To: <255061.patch.a92613918693@nixpkgs.nixlore.dev>
References: <255061@nixpkgs.nixlore.dev> <255061.patch.a92613918693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255061#discussion_r1335022061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
> @@ -4,19 +4,21 @@
> [...]
>    inherit (xgboost) version src meta;
>  
>    disabled = pythonOlder "3.8";
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ xgboost ];
> -  propagatedBuildInputs = [ numpy scipy ];
> +  propagatedBuildInputs = [ numpy scipy hatchling ];

I think hatchling is build-time dependency, so it should go to nativeBuildInputs.

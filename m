From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Aug 2022 23:36:22 +0000
Message-ID: <186762.rc946221858@nixpkgs.nixlore.dev>
In-Reply-To: <186762.rc946221139@nixpkgs.nixlore.dev>
References: <186762@nixpkgs.nixlore.dev> <186762.rc946221139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186762#discussion_r946221858
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/osm2pgsql/default.nix b/pkgs/tools/misc/osm2pgsql/default.nix
> @@ -12,33 +13,42 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-6FVMv+DowMYdRdsQFL2iwG/V9D2cLWkHUVkmR3/TuUI=";
> +    hash = "sha256-MWJzCZdqvy/nH1Doj0fmGuzTubaHDnPOED7qgzvJ3ZU=";
>    };
>  
> +  postPatch = ''
> +    rm -r contrib

It removes bundled libraries (libosmium, protozero, fmt, rapidjson), just to make sure external ones are used.

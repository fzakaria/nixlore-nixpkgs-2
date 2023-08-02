From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_postgresqlPackages.postgis:_enable_address=5Fst?= =?utf-8?q?andardizer,_fix_docs_ins=E2=80=A6?=
Date: Wed, 02 Aug 2023 20:38:42 +0000
Message-ID: <246657.rc1282396569@nixpkgs.nixlore.dev>
In-Reply-To: <246657.rc1281432635@nixpkgs.nixlore.dev>
References: <246657@nixpkgs.nixlore.dev> <246657.rc1281432635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246657#discussion_r1282396569
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-dOs1bj+F8UIzeRATNgiBtnSPeAgcxoj/nW8PZzp2LRM=";
>    };
>  
> -  buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc ]
> +  buildInputs = [ libxml2 postgresql geos proj gdal json_c protobufc pcre2.dev ]

I wasn't sure either.. had to ask in matrix :D - `.dev` just brings in the libraries, while `pcre2` would bring in the bins too. I think for this case `.dev` is correct.

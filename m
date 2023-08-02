From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_postgresqlPackages.postgis:_enable_address=5Fst?= =?utf-8?q?andardizer,_fix_docs_ins=E2=80=A6?=
Date: Wed, 02 Aug 2023 06:01:13 +0000
Message-ID: <246657.rc1281432635@nixpkgs.nixlore.dev>
In-Reply-To: <246657.patch.990101d725de@nixpkgs.nixlore.dev>
References: <246657@nixpkgs.nixlore.dev> <246657.patch.990101d725de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246657#discussion_r1281432635
X-GitHub-Login: thoughtpolice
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

Hmmm, do we need the `dev` input? Wouldn't normal `pcre2` work fine? I know there are cases where it's necessary (the reasons escape me) but if `.dev` is needed, I'd believe it.

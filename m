From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_postgresqlPackages.postgis:_enable_address=5Fst?= =?utf-8?q?andardizer,_fix_docs_ins=E2=80=A6?=
Date: Wed, 02 Aug 2023 00:22:48 +0000
Message-ID: <246657.rc1281262585@nixpkgs.nixlore.dev>
In-Reply-To: <246657.patch.990101d725de@nixpkgs.nixlore.dev>
References: <246657@nixpkgs.nixlore.dev> <246657.patch.990101d725de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246657#discussion_r1281262585
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -34,9 +35,9 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      sed -i 's@/usr/bin/file@${file}/bin/file@' configure
> -    configureFlags="--datadir=$out/share/postgresql --datarootdir=$out/share/postgresql --bindir=$out/bin --with-gdalconfig=${gdal}/bin/gdal-config --with-jsondir=${json_c.dev}"
> +    configureFlags="--datadir=$out/share/postgresql --datarootdir=$out/share/postgresql --bindir=$out/bin --docdir=$doc/share/doc/$pname --with-gdalconfig=${gdal}/bin/gdal-config --with-jsondir=${json_c.dev}"

I think `$pname` here needs to be `${pname}` since it's coming from nix and not a shell var. (same for below)

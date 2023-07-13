From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.6.4 -> 3.7.0
Date: Thu, 13 Jul 2023 10:26:16 +0000
Message-ID: <239458.rc1262357965@nixpkgs.nixlore.dev>
In-Reply-To: <239458.rc1254926449@nixpkgs.nixlore.dev>
References: <239458@nixpkgs.nixlore.dev> <239458.rc1254926449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239458#discussion_r1262357965
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -88,6 +89,7 @@ stdenv.mkDerivation rec {
>      "-DGEOTIFF_LIBRARY_RELEASE=${lib.getLib libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
>      "-DMYSQL_INCLUDE_DIR=${lib.getDev libmysqlclient}/include/mysql"
>      "-DMYSQL_LIBRARY=${lib.getLib libmysqlclient}/lib/${lib.optionalString (libmysqlclient.pname != "mysql") "mysql/"}libmysqlclient${stdenv.hostPlatform.extensions.sharedLibrary}"
> +    "-DBUILD_TESTING=ON"

Sorry, we should check `doInstallCheck` instead.

This 

```
  ] ++ lib.optionals doInstallCheck [
```

works. @kidanger , are you able to change it ?

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Fri, 20 Nov 2020 05:11:15 +0000
Message-ID: <91944.rc527401371@nixpkgs.nixlore.dev>
In-Reply-To: <91944.rc527194016@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.rc527194016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r527401371
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -184,13 +183,12 @@ server = stdenv.mkDerivation (common // {
> [...]
>      "-DWITH_ROCKSDB_JEMALLOC=ON"
> -  ] ++ optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl || !withStorageToku) [
> -    "-DWITHOUT_TOKUDB=1"
> -  ] ++ optional (!stdenv.hostPlatform.isDarwin && withStorageToku) [
> -    "-DWITH_JEMALLOC=static"
> -  ] ++ optional stdenv.hostPlatform.isDarwin [
> +  ] ++ optional (!stdenv.hostPlatform.isDarwin) [
> +    "-DWITH_JEMALLOC=yes"

This option forces cmake to build with jemalloc support:
https://github.com/MariaDB/server/blob/10.5/cmake/jemalloc.cmake#L11-L12
This is not static. Static build with option `"-DWITH_JEMALLOC=static"`
https://github.com/MariaDB/server/blob/10.5/cmake/jemalloc.cmake#L18-L21

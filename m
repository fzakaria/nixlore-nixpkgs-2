From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Thu, 19 Nov 2020 20:58:39 +0000
Message-ID: <91944.rc527194016@nixpkgs.nixlore.dev>
In-Reply-To: <91944.patch.856a8b6ab550@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.patch.856a8b6ab550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r527194016
X-GitHub-Login: ajs124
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

Why are we switching from jemalloc=static? Why were we doing that in the first place?

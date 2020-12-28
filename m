From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.5.0-P1 -> 1.8.2
Date: Mon, 28 Dec 2020 15:27:58 +0000
Message-ID: <107759.rc549387301@nixpkgs.nixlore.dev>
In-Reply-To: <107759.patch.f07cef2e7fff@nixpkgs.nixlore.dev>
References: <107759@nixpkgs.nixlore.dev> <107759.patch.f07cef2e7fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107759#discussion_r549387301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
> @@ -20,15 +20,20 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-pgsql=${postgresql}/bin/pg_config"
>      "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config"
> +    "--with-pgsql=${postgresql}/bin/pg_config"
>    ];
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];
>    buildInputs = [
> -    openssl log4cplus boost python3 libmysqlclient

openssl, gmp and bzip2 can be removed from inputs if no longer needed.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: add options for optional dependencies
Date: Mon, 21 Jun 2021 08:52:45 +0000
Message-ID: <127604.rc655193475@nixpkgs.nixlore.dev>
In-Reply-To: <127604.patch.6e44a6772645@nixpkgs.nixlore.dev>
References: <127604@nixpkgs.nixlore.dev> <127604.patch.6e44a6772645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127604#discussion_r655193475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
> @@ -24,7 +32,14 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optional brotliSupport brotli
> +    ++ lib.optional c-aresSupport c-ares
> +    ++ lib.optional sqliteSupport sqlite
> +    ++ lib.optional postgresSupport postgresql
> +    ++ lib.optional redisSupport hiredis
> +    ++ lib.optional mysqlSupport libmysqlclient
> +    # drogon uses mariadb for mysql (see https://github.com/an-tao/drogon/wiki/ENG-02-Installation#Library-Dependencies)
> +    ++ lib.optional mysqlSupport mariadb;

```suggestion
    # drogon uses mariadb for mysql (see https://github.com/an-tao/drogon/wiki/ENG-02-Installation#Library-Dependencies)
    ++ lib.optionals mysqlSupport [ libmysqlclient mariadb ];
```

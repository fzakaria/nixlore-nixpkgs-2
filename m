From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: fix musl, make Numa optional; pmdk: remove
Date: Wed, 08 Feb 2023 16:05:25 +0000
Message-ID: <214981.rc1100356789@nixpkgs.nixlore.dev>
In-Reply-To: <214981.patch.8e8822c87271@nixpkgs.nixlore.dev>
References: <214981@nixpkgs.nixlore.dev> <214981.patch.8e8822c87271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214981#discussion_r1100356789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -169,16 +173,14 @@ let
> [...]
>          ++ lib.optional (!stdenv.hostPlatform.isDarwin) mytopEnv
>          ++ lib.optionals withStorageMroonga [ kytea libsodium msgpack zeromq ]
>          ++ lib.optionals (lib.versionAtLeast common.version "10.7") [ fmt_8 ];
>  
>        propagatedBuildInputs = lib.optionals withEmbedded
> -        (lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) pmdk.lib
> -         ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch32) numactl);
> +        (lib.optional withNuma numactl);

The conditions could have been combined here IIUTC

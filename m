From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2: 1.51.0 -> 1.54.0
Date: Wed, 07 Jun 2023 20:31:02 +0000
Message-ID: <234676.rc1222124372@nixpkgs.nixlore.dev>
In-Reply-To: <234676.patch.830db0d715f1@nixpkgs.nixlore.dev>
References: <234676@nixpkgs.nixlore.dev> <234676.patch.830db0d715f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234676#discussion_r1222124372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -27,41 +27,39 @@
> [...]
> +  buildInputs = lib.optionals enableApp [ c-aresMinimal libev zlib ]
> +    ++ lib.optionals (enableApp && !enableHttp3) [ openssl ]
>      ++ lib.optionals (enableGetAssets) [ libxml2 ]
>      ++ lib.optionals (enableHpack) [ jansson ]
>      ++ lib.optionals (enableJemalloc) [ jemalloc ]
> -    ++ lib.optionals (enablePython) [ python3Packages.python ncurses python3Packages.setuptools ];
> +    ++ lib.optionals (enableHttp3) [ ngtcp2 nghttp3 quictls ]
> +    ++ lib.optionals (enablePython) [ python3Packages.python ];

```suggestion
    ++ lib.optionals (enablePython) [ python3 ];
```

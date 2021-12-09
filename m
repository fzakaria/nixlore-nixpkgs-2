From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Thu, 09 Dec 2021 08:55:15 +0000
Message-ID: <149684.rc765560268@nixpkgs.nixlore.dev>
In-Reply-To: <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev> <149684.patch.65dfe147b762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#discussion_r765560268
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -14,36 +14,37 @@
> [...]
> -    ++ optionals stdenv.hostPlatform.isDarwin [ CoreServices cctools perl ]
> -    ++ optional (!stdenv.hostPlatform.isDarwin) [ jemalloc ];
> +    curl libiconv ncurses openssl zlib
> +  ] ++ (packageSettings.extraBuildInputs or [])
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ libkrb5 systemd ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices cctools perl ]
> +    ++ lib.optional (!stdenv.hostPlatform.isDarwin) [ jemalloc ]
> +    ++ (if (lib.versionOlder version "10.6") then [ libaio ] else [ liburing ])

uring is only available on Linux. I forgot to keep the check for that here. Let's not break Darwin again.

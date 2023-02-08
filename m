From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Wed, 08 Feb 2023 16:34:10 +0000
Message-ID: <215336.rc1100394860@nixpkgs.nixlore.dev>
In-Reply-To: <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev> <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#discussion_r1100394860
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -31,23 +32,28 @@ let
> [...]
>          };
>  
> -        buildInputs = [ libressl boost ];
> -        nativeBuildInputs = [ cmake ninja python3 openjdk mono ]
> +        buildInputs = [ ssl boost ]
> +          ++ lib.optionals (lib.versionAtLeast version "7.1.0") [ msgpack toml11 ];
> +
> +        nativeBuildInputs = [ pkg-config cmake ninja python3 openjdk mono ]

I initially added `pkg-config` to help resolve OpenSSL/LibreSSL, but we still need to explicitly tell CMake where to find them. I can remove `pkg-config` again if preferred.

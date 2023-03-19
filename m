From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: build with libnl
Date: Sun, 19 Mar 2023 07:11:55 +0000
Message-ID: <221476.rc1141274215@nixpkgs.nixlore.dev>
In-Reply-To: <221476.rc1141210083@nixpkgs.nixlore.dev>
References: <221476@nixpkgs.nixlore.dev> <221476.rc1141210083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221476#discussion_r1141274215
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpcap/default.nix b/pkgs/development/libraries/libpcap/default.nix
> @@ -19,10 +20,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = lib.optionals withRemote [ libxcrypt ];
> +  buildInputs = lib.optionals stdenv.isLinux [ libnl ]
> +    ++ lib.optionals withRemote [ libxcrypt ];
>  
>    nativeBuildInputs = [ flex bison ]
> -    ++ lib.optionals withBluez [ bluez.dev pkg-config ];
> +    ++ lib.optionals stdenv.isLinux [ pkg-config ]

Bluez builds only on linux, so pkg-config is always used when building with withBluez.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: 0.15.0 -> 0.17.0
Date: Tue, 25 Jul 2023 14:52:15 +0000
Message-ID: <236613.rc1273672220@nixpkgs.nixlore.dev>
In-Reply-To: <236613.rc1273662011@nixpkgs.nixlore.dev>
References: <236613@nixpkgs.nixlore.dev> <236613.rc1273662011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236613#discussion_r1273672220
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
>      "-DENABLE_STATIC_LIB=OFF"
>    ];
>  
> +  preConfigure = ''
> +    substituteInPlace crypto/includes/CMakeLists.txt \
> +      --replace 'ngtcp2/ngtcp2_crypto_openssl.h' 'ngtcp2/ngtcp2_crypto_quictls.h'

Added comment.

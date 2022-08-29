From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nng: added tls and mbedtls support
Date: Mon, 29 Aug 2022 00:46:57 +0000
Message-ID: <188668.rc956809586@nixpkgs.nixlore.dev>
In-Reply-To: <188668.rc956781957@nixpkgs.nixlore.dev>
References: <188668@nixpkgs.nixlore.dev> <188668.rc956781957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188668#discussion_r956809586
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nng/default.nix b/pkgs/development/libraries/nng/default.nix
> @@ -11,15 +11,21 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals mbedtlsSupport [ mbedtls ];
>  
> -  cmakeFlags = [ "-G Ninja" ];
> +  buildInputs = lib.optional mbedtlsSupport [ mbedtls ];
> +
> +  cmakeFlags = [ "-G Ninja" ]
> +    ++ lib.optionals mbedtlsSupport [ "-DMBEDTLS_ROOT_DIR=${mbedtls}" ]
> +    ++ lib.optionals (tlsSupport || mbedtlsSupport) [ "-DNNG_ENABLE_TLS=ON" ];

Done

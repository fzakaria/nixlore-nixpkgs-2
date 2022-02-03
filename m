From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curlHTTP3: enable darwin build
Date: Thu, 03 Feb 2022 21:30:47 +0000
Message-ID: <158008.rc798985058@nixpkgs.nixlore.dev>
In-Reply-To: <158008.patch.db694ca48b11@nixpkgs.nixlore.dev>
References: <158008@nixpkgs.nixlore.dev> <158008.patch.db694ca48b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158008#discussion_r798985058
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -15,8 +16,9 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-uBmD26EYT8zxmHD5FuHCbEuTdWxer/3uhRp8PhUT87M=";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config cunit file ];
> -  buildInputs = [ jemalloc libev nghttp3 quictls ];
> +  nativeBuildInputs = [ autoreconfHook pkg-config file ];
> +  buildInputs = [ libev nghttp3 quictls ] ++ lib.optional withJemalloc jemalloc;

Maybe this an variant?
```
  buildInputs = [ libev nghttp3 quictls ] ++ lib.optional stdenv.hostPlatform.isLinux jemalloc;
```

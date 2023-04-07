From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpg_query: also build shared library
Date: Fri, 07 Apr 2023 09:30:11 +0000
Message-ID: <222575.rc1160579201@nixpkgs.nixlore.dev>
In-Reply-To: <222575.rc1160312305@nixpkgs.nixlore.dev>
References: <222575@nixpkgs.nixlore.dev> <222575.rc1160312305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222575#discussion_r1160579201
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpg_query/default.nix b/pkgs/development/libraries/libpg_query/default.nix
> @@ -13,13 +13,20 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      install -Dm644 -t $out/lib libpg_query.a
>      install -Dm644 -t $out/include pg_query.h
> +  '' + lib.optionalString stdenv.isLinux ''
> +    install -Dm644 -t $out/lib libpg_query.so
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    install -Dm644 -t $out/lib libpg_query.dylib

Ah, thanks, I failed to find something like this the first time around! Applied.

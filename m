From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Tue, 26 Apr 2022 15:43:53 +0000
Message-ID: <169600.rc858878485@nixpkgs.nixlore.dev>
In-Reply-To: <169600.rc858106910@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.rc858106910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r858878485
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mimetic/default.nix b/pkgs/development/libraries/mimetic/default.nix
> @@ -11,7 +11,13 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = lib.optional stdenv.isAarch64 ./narrowing.patch;
> +  patches = [
> +    # Fix build with gcc11
> +    (fetchpatch {
> +      url = "https://github.com/tat/mimetic/commit/bf84940f9021950c80846e6b1a5f8b0b55991b00.patch";
> +      sha256 = "sha256-1JW9zPg67BgNsdIjK/jp9j7QMg50eRMz5FsDsbbzBlI=";
> +    })
> +  ] ++ lib.optional stdenv.isAarch64 [ ./narrowing.patch ];

I tried this, but the `./narrowing.patch` doesn't work outside of Aarch64 (at least not in x86_64), so I fixed the `optional` call but kept the conditional.

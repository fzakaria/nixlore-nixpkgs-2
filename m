From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepo: add darwin support
Date: Sat, 19 Dec 2020 19:33:15 +0000
Message-ID: <107104.rc546274324@nixpkgs.nixlore.dev>
In-Reply-To: <107104.rc546273932@nixpkgs.nixlore.dev>
References: <107104@nixpkgs.nixlore.dev> <107104.rc546273932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107104#discussion_r546274324
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/librepo/default.nix b/pkgs/tools/package-management/librepo/default.nix
> @@ -35,11 +35,10 @@ stdenv.mkDerivation rec {
> [...]
>      glib
>      openssl
> -    zchunk
>      curl
>      check
>      gpgme
> -  ];
> +  ] ++ stdenv.lib.optional stdenv.isLinux zchunk;

Added a comment. I guess I could add one futher down as well, but the file is small enough that this is probably fine

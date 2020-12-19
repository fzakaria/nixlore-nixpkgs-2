From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepo: add darwin support
Date: Sat, 19 Dec 2020 19:28:28 +0000
Message-ID: <107104.rc546273932@nixpkgs.nixlore.dev>
In-Reply-To: <107104.patch.8718533c22ae@nixpkgs.nixlore.dev>
References: <107104@nixpkgs.nixlore.dev> <107104.patch.8718533c22ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107104#discussion_r546273932
X-GitHub-Login: flokli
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

Can you add a comment here summarizing zchunk currently is broken on darwin, but fine otherwise?

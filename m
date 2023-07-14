From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix build with clang 16
Date: Fri, 14 Jul 2023 22:22:48 +0000
Message-ID: <243537.rc1264214948@nixpkgs.nixlore.dev>
In-Reply-To: <243537.patch.865b541b7aaf@nixpkgs.nixlore.dev>
References: <243537@nixpkgs.nixlore.dev> <243537.patch.865b541b7aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243537#discussion_r1264214948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -62,6 +62,11 @@ stdenv.mkDerivation rec {
>      glib
>    ];
>  
> +  patches = [
> +    # Fix implicit declaration of `strcasecmp`, which is an error on clang 16.
> +    ./fix-implicit-strcasecmp.patch

Could you please forward this [upstream](https://gitlab.gnome.org/GNOME/at-spi2-core) and then use `fetchpatch` here?

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix build with clang 16
Date: Fri, 14 Jul 2023 22:21:55 +0000
Message-ID: <243537.rc1264214573@nixpkgs.nixlore.dev>
In-Reply-To: <243537.patch.865b541b7aaf@nixpkgs.nixlore.dev>
References: <243537@nixpkgs.nixlore.dev> <243537.patch.865b541b7aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243537#discussion_r1264214573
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

GNOME packages prefer having `patches` just after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.

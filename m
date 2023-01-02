From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: add brotli
Date: Mon, 02 Jan 2023 15:46:08 +0000
Message-ID: <207284.rc1060102580@nixpkgs.nixlore.dev>
In-Reply-To: <207284.rc1060097764@nixpkgs.nixlore.dev>
References: <207284@nixpkgs.nixlore.dev> <207284.rc1060097764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207284#discussion_r1060102580
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-R2byAVfMTPDNKS+Av5F/ktHEObJDrDAY3r9rkUDEGn8=";
>    };
>  
> -  propagatedBuildInputs = [ zlib bzip2 libpng ]; # needed when linking against freetype
> +  propagatedBuildInputs = [ zlib bzip2 brotli libpng ]; # needed when linking against freetype

well idk, the freetype2.pc contains `Requires.private: zlib, bzip2, libpng, libbrotlidec` which are for static things?

pkgsStatic.fontconfig` built with it in buildInputs

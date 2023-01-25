From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gd4o: fix build on darwin and probably on linux
Date: Wed, 25 Jan 2023 13:18:41 +0000
Message-ID: <212502.rc1086630139@nixpkgs.nixlore.dev>
In-Reply-To: <212502.rc1086434726@nixpkgs.nixlore.dev>
References: <212502@nixpkgs.nixlore.dev> <212502.rc1086434726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212502#discussion_r1086630139
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gd4o/default.nix b/pkgs/development/ocaml-modules/gd4o/default.nix
> @@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ocaml findlib libjpeg libpng ];
>    propagatedBuildInputs = [ gd zlib freetype ];
>  
> +  prePatch = ''
> +    substituteInPlace Makefile --replace gcc cc
> +  '';

Weird I thought command-line variable have lower precedence than variable defined with `CC=gcc` in makefile and we must use `CC ?= gcc` to allow such override.

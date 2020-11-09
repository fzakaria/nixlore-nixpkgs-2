From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Mon, 09 Nov 2020 13:39:26 +0000
Message-ID: <92708.rc519820665@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r519820665
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,37 +1,23 @@
> [...]
> -        -e 's@-o root -g root@@' \
> -        -e 's@ldconfig@echo not running ldconfig@' \
> -        -i Makefile.gnu Makefile.fip
> -  '';
> +  patches = ./unbundle.diff;
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ unzip libtiff libpng zlib libwebp libraw openexr openjpeg libjpeg jxrlib ] ++ lib.optional stdenv.isDarwin darwin.cctools;

If `unzip` is only used at build time it should be in `nativeBuildInputs`. ALso `cctools` should be in `nativeBuildInputs`.

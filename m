From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 20 Nov 2021 19:48:23 +0000
Message-ID: <144306.rc753707932@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r753707932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/graphicsmagick/default.nix b/pkgs/applications/graphics/graphicsmagick/default.nix
> @@ -37,7 +75,25 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i 's/-ltiff.*'\'/\'/ $out/bin/*
> +    # Install perl bindings
> +    cd PerlMagick
> +    sed -i -e "s:'LDDLFLAGS'  => \"\(.*\)\":'LDDLFLAGS'  => \"-L$dev/usr/lib \1\":" Makefile.PL
> +    perl Makefile.PL INSTALLDIRS=vendor PREFIX=/usr DESTDIR="$out"
> +    sed -i -e "s/LDLOADLIBS =/LDLOADLIBS = -lGraphicsMagick/" Makefile
> +
> +    make

Do we need to add -j$NIX_BUILD_CORES here?

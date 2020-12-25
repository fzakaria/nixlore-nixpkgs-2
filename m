From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: use cmake rules
Date: Fri, 25 Dec 2020 20:33:02 +0000
Message-ID: <97703.rc548909415@nixpkgs.nixlore.dev>
In-Reply-To: <97703.patch.1571ac51caa6@nixpkgs.nixlore.dev>
References: <97703@nixpkgs.nixlore.dev> <97703.patch.1571ac51caa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97703#discussion_r548909415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -23,25 +23,7 @@ in stdenv.mkDerivation {
> [...]
> -    cat ../lib/pkgconfig/magma.pc.in                   | \
> -    sed -e s:@INSTALL_PREFIX@:"$out":          | \
> -    sed -e s:@CFLAGS@:"-I$out/include":    | \
> -    sed -e s:@LIBS@:"-L$out/lib -lmagma -lmagma_sparse": | \
> -    sed -e s:@MAGMA_REQUIRED@::                       \
> -        > $out/lib/pkgconfig/magma.pc
> -  '';
> +  enableParallelBuilding = true;

Enabled by default for cmake builds IIRC.

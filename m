From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Fri, 04 Sep 2020 08:54:49 +0000
Message-ID: <97009.rc483483496@nixpkgs.nixlore.dev>
In-Reply-To: <97009.rc483242107@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev> <97009.rc483242107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#discussion_r483483496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/default.nix b/pkgs/tools/graphics/netpbm/default.nix
> @@ -27,16 +28,43 @@ stdenv.mkDerivation {
> [...]
> +
> +      substituteInPlace GNUmakefile \
> +          --replace 'pkg-config' '${buildPackages.pkgconfig}/bin/${buildPackages.pkgconfig.targetPrefix}pkg-config'
> +
> +      substituteInPlace config.mk.in \
> +          --replace 'AR = ar' 'AR = ${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar'
> +      substituteInPlace config.mk.in \
> +          --replace 'RANLIB = ranlib' 'RANLIB = ${stdenv.lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib'

The resulting file just gets included into Makefile, so later definitions should override the previous ones.

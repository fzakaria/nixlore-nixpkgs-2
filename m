From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: Fix cross platform build
Date: Fri, 04 Sep 2020 07:36:23 +0000
Message-ID: <97009.rc483442192@nixpkgs.nixlore.dev>
In-Reply-To: <97009.rc483242107@nixpkgs.nixlore.dev>
References: <97009@nixpkgs.nixlore.dev> <97009.rc483242107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97009#discussion_r483442192
X-GitHub-Login: kampka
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

The difference is that the rest of the configure flags are commented out in the `config.mk` while AR and RANLIB are not.
It might work to just append, but I am not very familiar with the semantics here, so I opted for the most explicit solution.

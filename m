From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluespec unstable-2020.02.09 -> unstable-2020.11.04
Date: Fri, 13 Nov 2020 19:31:33 +0000
Message-ID: <103730.rc523178853@nixpkgs.nixlore.dev>
In-Reply-To: <103730.rc523136152@nixpkgs.nixlore.dev>
References: <103730@nixpkgs.nixlore.dev> <103730.rc523136152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103730#discussion_r523178853
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -54,13 +61,13 @@ in stdenv.mkDerivation rec {
> [...]
> -      url = "https://github.com/flokli/bsc/commit/0bd48ecc2561541dc1368918863c0b2f4915006f.patch";
> -      sha256 = "0bam9anld33zfi9d4gs502g94w49zhl5iqmbs2d1p5i19aqpy38l";
> -    })
> -  ];
> +
> +  postUnpack = ''
> +    mkdir -p $sourceRoot/src/vendor/yices/v2.6/yices2
> +    # XXX: only works because yices.src isn't a tarball.

Does the source code need to be there, or can we patch the build system to accept an external yices, and set paths to header files and libraries (or have the buildsystem ask pkgconfig for it)

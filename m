From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Thu, 26 Aug 2021 11:42:50 +0000
Message-ID: <135667.rc696549069@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc696168671@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc696168671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r696549069
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1221,6 +1221,25 @@ let
> [...]
> +    # The meta::cpan version of this module has been unmaintained from 2009
> +    # This uses an updated version from the ZBar repo that works with the current ZBar library
> +    src = "${pkgs.zbar.src}/perl";
> +    postPatch = ''
> +      substituteInPlace Makefile.PL --replace "-lzbar" "-L${pkgs.zbar.lib}/lib -lzbar"
> +      rm t/Processor.t
> +    '';
> +    buildInputs =[ TestMore ExtUtilsMakeMaker ];

@SuperSandro2000 `TestMore` is linked to `null` since it is in core. https://github.com/NixOS/nixpkgs/pull/135667#discussion_r695806783

(Not sure why the "Basic evaluation checks" test fail. Thought it might be related to aarch64-darwin?)

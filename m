From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.PerlMagick: enable hdri
Date: Thu, 18 Mar 2021 11:34:45 +0000
Message-ID: <116726.rc596777283@nixpkgs.nixlore.dev>
In-Reply-To: <116726.patch.26706450169e@nixpkgs.nixlore.dev>
References: <116726@nixpkgs.nixlore.dev> <116726.patch.26706450169e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116726#discussion_r596777283
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16756,6 +16752,10 @@ let
>      preConfigure =
>        ''
>          sed -i -e 's|my \$INC_magick = .*|my $INC_magick = "-I${pkgs.imagemagick.dev}/include/ImageMagick";|' Makefile.PL
> +
> +        # Enable HDRI support to match the native ImageMagick 7 defaults
> +        # See: https://github.com/ImageMagick/ImageMagick/issues/3402#issuecomment-801195538
> +        sed -i 's|MAGICKCORE_HDRI_ENABLE=0|MAGICKCORE_HDRI_ENABLE=1|' Makefile.PL

Why not `substituteInPlace`?

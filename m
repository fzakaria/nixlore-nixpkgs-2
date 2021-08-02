From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageMagick: 7.0.10 -> 7.0.11
Date: Mon, 02 Aug 2021 05:40:51 +0000
Message-ID: <132237.r719806242@nixpkgs.nixlore.dev>
In-Reply-To: <132237@nixpkgs.nixlore.dev>
References: <132237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132237#pullrequestreview-719806242
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for fixing this package.

The `pname` and the attribute name should be updated to `ImageMagick` instead
of `PerlMagick` across nixpkgs to match the new CPAN name and the Perl module
name.

Also, the HDRI patch/configure step can now be removed with this new version:

```patch
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b0a1424fec5..bad31bf8f72 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16978,11 +16978,6 @@ let
     preConfigure =
       ''
         sed -i -e 's|my \$INC_magick = .*|my $INC_magick = "-I${pkgs.imagemagick.dev}/include/ImageMagick";|' Makefile.PL
-
-        # Enable HDRI support to match the native ImageMagick 7 defaults
-        # See: https://github.com/ImageMagick/ImageMagick/issues/3402#issuecomment-801195538
-        substituteInPlace Makefile.PL \
-          --replace 'MAGICKCORE_HDRI_ENABLE=0' 'MAGICKCORE_HDRI_ENABLE=1'
       '';
   };
```

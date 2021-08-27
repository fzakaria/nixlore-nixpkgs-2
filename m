From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Fri, 27 Aug 2021 17:11:12 +0000
Message-ID: <133753.rc697596729@nixpkgs.nixlore.dev>
In-Reply-To: <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r697596729
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10445,6 +10445,21 @@ let
> [...]
> +    pname = "Image-OCR-Tesseract";
> +    version = "1.26";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEOCHARRE/Image-OCR-Tesseract-1.26.tar.gz";
> +      sha256 = "98d904266a7062f09c9b46f77c4e94529e1fe99339e3f83fda1f92013f007cea";
> +    };
> +    nativeBuildInputs = [ pkgs.which ];
> +    propagatedBuildInputs = [ FileFindRule FileWhich LEOCHARRECLI StringShellQuote pkgs.tesseract pkgs.imagemagick ];

Just realized that this is broken as the module cannot locate the tesseract binary.
From the module:
```BEGIN {
   use File::Which 'which';
   $WHICH_TESSERACT = which('tesseract');
   $WHICH_CONVERT   = which('convert');
 
   $WHICH_TESSERACT or die("Is tesseract installed? Cannot find bin path to tesseract.");
   $WHICH_CONVERT or die("Is convert installed? Cannot find bin path to convert.");
}
```
How do you propagate c binaries here @zakame? 
Hope its ok that im directing all my queries towards you :)

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.LaTeXML: 0.8.5 -> 0.8.6
Date: Sat, 02 Oct 2021 11:30:25 +0000
Message-ID: <140173.rc720667443@nixpkgs.nixlore.dev>
In-Reply-To: <140173.rc720601035@nixpkgs.nixlore.dev>
References: <140173@nixpkgs.nixlore.dev> <140173.rc720601035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140173#discussion_r720667443
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11353,16 +11353,13 @@ let
> [...]
>        url = "mirror://cpan/authors/id/B/BR/BRMILLER/${pname}-${version}.tar.gz";
> -      sha256 = "0dr69rgl4si9i9ww1r4dc7apgb7y6f7ih808w4g0924cvz823s0x";
> +      sha256 = "1ccvdq7asxq6iw8x8ihwf5xs2mp7fkwm467xy7g8spkznr8wcacm";
>      };
>      outputs = [ "out" "tex" ];
> -    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent ImageMagick PodParser TextUnidecode XMLLibXSLT ];
> -    preCheck = ''
> -      rm t/931_epub.t # epub test fails

Oh. Apparently the error is
```
Error in tempdir() using /build/XXXXXXXXXX: Parent directory (/build) is not safe (Directory owned neither by root nor the current user) at /build/LaTeXML-0.8.6/blib/script/../lib/LaTeXML.pm line 196.
```
I'll remove the test as I don't see an obvious way to handle this.

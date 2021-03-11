From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.FileMap: add perlPreHook for $LD override
Date: Thu, 11 Mar 2021 04:03:23 +0000
Message-ID: <115672.rc592051458@nixpkgs.nixlore.dev>
In-Reply-To: <115672.rc591261672@nixpkgs.nixlore.dev>
References: <115672@nixpkgs.nixlore.dev> <115672.rc591261672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115672#discussion_r592051458
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -8016,6 +8016,7 @@ let
>        url = "mirror://cpan/authors/id/L/LE/LEONT/File-Map-0.67.tar.gz";
>        sha256 = "1hpv4aprgypjxjx1kzbjnf6r29a98rw7mndlinixzk62vyz5sy0j";
>      };
> +    perlPreHook = "export LD=$CC";

Thanks @kvtb @SuperSandro2000 for the inputs!

I do wonder if it is well worth making `export LD=$CC` across all perl module packages that need it (e.g. XS or FFI modules, not pure-Perl modules.)  What we really want is to use whatever `$Config{ld}` was used upon building the perl binary for maximum compatibility with the module being built:


```
[zakame:~] 49s % nix-shell -p stdenv -p perl532
[zakame:~] % where perl
/nix/store/192j9y62kp6a5kjw1ylgg1s4w7yxchc5-perl-5.32.1/bin/perl
/home/zakame/.plenv/shims/perl
/usr/bin/perl
[zakame:~] % echo $LD  
ld
[zakame:~] % where $LD     
/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/ld
/nix/store/jlyaypckqlapwqpck7jscs6qcdwg9bk3-binutils-wrapper-2.35.1/bin/ld
/nix/store/cp1sa3xxvl71cypiinw2c62i5s33chlr-binutils-2.35.1/bin/ld
/usr/bin/ld
[zakame:~] % perl -MConfig -E 'say $Config{ld}'
cc
```

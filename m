From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] perl536Packages: cross fixes
Date: Sat, 08 Apr 2023 16:56:40 +0000
Message-ID: <225086.rc1161134370@nixpkgs.nixlore.dev>
In-Reply-To: <225086.rc1161080472@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev> <225086.rc1161080472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086#discussion_r1161134370
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -255,6 +255,7 @@ let
>        url = "mirror://cpan/authors/id/P/PL/PLICEASE/Alien-Build-2.37.tar.gz";
>        hash = "sha256-MAC8vphIJkP3a7z/zkL9SPJMY6ZFf4qiwWlfSBrJ7VE=";
>      };
> +    nativeBuildInputs = [ buildPackages.perl ];

My thought process behind not guarding was "a full perl is also required for native builds, so this is just more explicit". On the other hand, guarding this with `/nix/store/av8clvjy4d91ybmsc92lgaxnvlif4g6l-perl5.36.0-Alien-Build-2.37-i686-unknown-linux-gnu.drv` also has the additional benefit that it doesn't change the evaluation for native builds, (hopefully) cutting down the number of rebuilds significantly. Will update.

Adding a simple comment like "when cross-compiling, `buildPerlPackage` only appends `perl.mini` to nativeBuildInputs, but this build needs a full perl" to each of these lines should be enough, right?
edit: the wording from your PR #222427 ("Override default intepreter perl.mini") is better

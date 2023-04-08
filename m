From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] perl536Packages: cross fixes
Date: Sat, 08 Apr 2023 08:00:20 +0000
Message-ID: <225086.rc1161080472@nixpkgs.nixlore.dev>
In-Reply-To: <225086.patch.b4f132adc7bf@nixpkgs.nixlore.dev>
References: <225086@nixpkgs.nixlore.dev> <225086.patch.b4f132adc7bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225086#discussion_r1161080472
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -255,6 +255,7 @@ let
>        url = "mirror://cpan/authors/id/P/PL/PLICEASE/Alien-Build-2.37.tar.gz";
>        hash = "sha256-MAC8vphIJkP3a7z/zkL9SPJMY6ZFf4qiwWlfSBrJ7VE=";
>      };
> +    nativeBuildInputs = [ buildPackages.perl ];

We should provide a comment to this hack and the assignment (which is an implicit override of perl.mini) should only be done for cross-compilation (to document the intention).

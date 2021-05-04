From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20210326_dd77f71 -> 2.4pre20210503_6d2553a; hydra-unstable: 2021-03-29 -> 2021-05-03
Date: Tue, 04 May 2021 21:39:07 +0000
Message-ID: <121739.rc626127071@nixpkgs.nixlore.dev>
In-Reply-To: <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
References: <121739@nixpkgs.nixlore.dev> <121739.patch.3f10b5ee66cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121739#discussion_r626127071
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3842,6 +3856,33 @@ let
> [...]
> +    version = "0.003";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/L/LE/LEONT/Crypt-Passphrase-0.003.tar.gz";
> +      sha256 = "685aa090f8179a86d6896212ccf8ccfde7a79cce857199bb14e2277a10d240ad";
> +    };
> +    meta = {
> +      description = "A module for managing passwords in a cryptographically agile manner";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];

Looks like release-20.09 doesn't have 276f91ec394f, so these commits will need to be modified by hand to reference `stdenv.lib` (or cherry-pick that commit...)

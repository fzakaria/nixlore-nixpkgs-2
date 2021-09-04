From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: fix cross compilation
Date: Sat, 04 Sep 2021 19:58:10 +0000
Message-ID: <136700.rc702322575@nixpkgs.nixlore.dev>
In-Reply-To: <136700.patch.3af3ca8cc23b@nixpkgs.nixlore.dev>
References: <136700@nixpkgs.nixlore.dev> <136700.patch.3af3ca8cc23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136700#discussion_r702322575
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -17207,13 +17207,19 @@ let
> [...]
>      pname = "PkgConfig";
>      version = "0.25026";
>      src = fetchurl {
>        url = "mirror://cpan/authors/id/P/PL/PLICEASE/PkgConfig-0.25026.tar.gz";
>        sha256 = "1862hzlkibqsgynrnwg43acycp4rlsv19gsybjwq39nnqb9mxfjd";
>      };
> +    # support cross-compilation by simplifying the way we get version during build
> +    postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''

Since this seems to be triggering rebuilds anyway, maybe we should do this unconditionally. (The substituteInPlace doesn't cause errors on failed match though, so maybe it doesn't matter.)

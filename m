From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: fix cross compilation
Date: Sun, 05 Sep 2021 03:41:25 +0000
Message-ID: <136700.rc702359835@nixpkgs.nixlore.dev>
In-Reply-To: <136700.rc702322575@nixpkgs.nixlore.dev>
References: <136700@nixpkgs.nixlore.dev> <136700.rc702322575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136700#discussion_r702359835
X-GitHub-Login: zakame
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

Yeah, I agree - either way, we're not really tied to `$PkgConfig::VERSION` at this point, since we're already supplying `${version}` through the derivation.

As a CPAN maintainer, i is actually rather strange for me to see this `do { require "./lib/MyModule.pm"; $MyModule::VERSION }` construct in a `Makefile.PL` - nowadays it is usually the other way around (some authoring tool writes to the module via the canonical setting in the `Makefile.PL` :thinking: )

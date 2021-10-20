From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ModuleBuild: fix cross compilation
Date: Wed, 20 Oct 2021 13:02:21 +0000
Message-ID: <142349.c947643887@nixpkgs.nixlore.dev>
In-Reply-To: <142349@nixpkgs.nixlore.dev>
References: <142349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142349#issuecomment-947643887
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me
```
$ nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuild
[..]
patching ./t/runthrough.t...
patching ./t/add_property_hash.t...
# running Build.PL --prefix /nix/store/d1j08ci68k3b7azs1bx2czp23hikci4n-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231 --installdirs site --config perl=/nix/store/1jm3ifss904lf1mx9br9jjd9dhz8a3py-perl-5.34.0-aarch64-unknown-linux-gnu-mini/bin/perl --fullperl "/nix/store/ypr273yvmr07n5n1w1gbcqnhpw7lbbvz-perl-5.34.0/bin/perl"

Checking optional features...
inc_bundling_support....disabled
  requires:
    ! inc::latest is not installed

ERRORS/WARNINGS FOUND IN PREREQUISITES.  You may wish to install the versions
of the modules indicated above before proceeding with this installation

Attempt to reload Scalar/Util.pm aborted.
Compilation failed in require at /nix/store/98rdfdqc7kax6ipm1jrmyqiacc7264vp-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/5.34.0/aarch64-linux/Data/Dumper.pm line 314.
Couldn't run Build.PL: No such file or directory at lib/Module/Build/Compat.pm line 341.
builder for '/nix/store/nj3615wg5djicv4icah9kzi7zppr6c28-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv' failed with exit code 2
error: build of '/nix/store/nj3615wg5djicv4icah9kzi7zppr6c28-perl5.34.0-Module-Build-aarch64-unknown-linux-gnu-0.4231.drv' failed

```

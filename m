From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Thu, 26 May 2022 18:42:30 +0000
Message-ID: <122472.c1138896881@nixpkgs.nixlore.dev>
In-Reply-To: <122472@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#issuecomment-1138896881
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying (and struggling) to deploy this in the context of trying to package `Tcl::Tk`. Since this is already using `buildPerlPackage` so the `mkTclDerivation` abstraction doesn't quite apply, I'm not totally sure where I'm supposed to be injecting Tk to make it available. @agbrooks @nixinator 

With this added to `perl-packages`:
```
  Tcl = buildPerlPackage {
    pname = "Tcl";
    version = "1.27";
    src = fetchurl {
      url = "mirror://cpan/authors/id/V/VK/VKON/Tcl-1.27.tar.gz";
      sha256 = "sha256-+DhYd6Sp7Z89OQPS0PfNcPrDzmgyxg9gCmghzuP7WHI=";
    };
    propagatedBuildInputs = [
      pkgs.tk
    ] ++ lib.optionals stdenv.isDarwin [
      darwin.apple_sdk.frameworks.CoreServices ];
    meta = {
      description = "Tcl extension module for perl";
      license = with lib.licenses; [ artistic1 gpl1Plus ];
    };
  };

  TclTk = buildPerlPackage {
    pname = "Tcl-Tk";
    version = "1.29";
    src = fetchurl {
      url = "mirror://cpan/authors/id/V/VK/VKON/Tcl-Tk-1.29.tar.gz";
      sha256 = "sha256-nVkLmSSUzRo/ty6gF+gezCptmQNKs6BOBz7ySpqdDmM=";
    };
    propagatedBuildInputs = [
      Tcl
    ];
    meta = {
      description = "Extension module for Perl giving access to Tk via the Tcl extension";
      license = with lib.licenses; [ artistic1 gpl1Plus ];
    };
  };
```

Trying to build `perlPackages.TclTk` yields:

```
$ nix-build $NIXPKGS -A perlPackages.TclTk
this derivation will be built:
  /nix/store/wf2l1cmymwqsgdhkrqf14xy6n1a9vvyx-perl5.34.1-Tcl-Tk-1.29.drv
building '/nix/store/wf2l1cmymwqsgdhkrqf14xy6n1a9vvyx-perl5.34.1-Tcl-Tk-1.29.drv'...
unpacking sources
unpacking source archive /nix/store/463c8n6piircfyw8kl087pjiii6yxcx9-Tcl-Tk-1.29.tar.gz
source root is Tcl-Tk-1.29
setting SOURCE_DATE_EPOCH to timestamp 1532877822 of file Tcl-Tk-1.29/MANIFEST
patching sources
configuring
patching ./t/unicode.t...
patching ./Makefile.PL...
patching ./tk-demos/widget...

Your Tcl installation (tclsh) fails to find Tk package.
One of possible reasons is missing file 'pkgIndex.tcl' in ..../tk8.4/
directory; Please check if you can feed 'package require Tk' to tclsh
no configure script, doing nothing
building
no Makefile, doing nothing
running tests
no Makefile or custom checkPhase, doing nothing
installing
install flags: SHELL=/nix/store/y3hpcrb8gnx6b6pb5b6s247rs13i1rgv-bash-5.1-p16/bin/bash pkgconfigdir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/lib/pkgconfig m4datadir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/share/aclocal aclocaldir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/share/aclocal install
make: *** No rule to make target 'install'.  Stop.
error: builder for '/nix/store/wf2l1cmymwqsgdhkrqf14xy6n1a9vvyx-perl5.34.1-Tcl-Tk-1.29.drv' failed with exit code 2;
       last 10 log lines:
       > One of possible reasons is missing file 'pkgIndex.tcl' in ..../tk8.4/
       > directory; Please check if you can feed 'package require Tk' to tclsh
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > running tests
       > no Makefile or custom checkPhase, doing nothing
       > installing
       > install flags: SHELL=/nix/store/y3hpcrb8gnx6b6pb5b6s247rs13i1rgv-bash-5.1-p16/bin/bash pkgconfigdir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/lib/pkgconfig m4datadir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/share/aclocal aclocaldir=/nix/store/9j3j2xkmfh3br1d1fldn12kwix6s47jk-perl5.34.1-Tcl-Tk-1.29/share/aclocal install
       > make: *** No rule to make target 'install'.  Stop.
```

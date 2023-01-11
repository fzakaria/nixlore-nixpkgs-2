From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Wed, 11 Jan 2023 23:37:40 +0000
Message-ID: <153343.c1379621036@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1379621036
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious if someone has an example of it working. It seems to be breaking because the ccache wrapper isn't outputting the right version information? Not entirely sure how the ccache wrapper works and do not want to go down the rabbit hole of figuring it out if it isn't necessary. The exact same build works with normal `stdenv`. This is the kernel build error:

```
make[1]: Entering directory '/build/linux-6.1/build'
  GEN     Makefile
  HOSTCC  scripts/basic/fixdep
  HOSTCC  scripts/kconfig/conf.o
  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
/nix/store/4g4vvpli8w1c7j4f6r6px1w9k1m46aj6-ccache-links-wrapper-/bin/cc: unknown assembler invoked
scripts/Kconfig.include:50: Sorry, this assembler is not supported.
make[2]: *** [../scripts/kconfig/Makefile:77: oldconfig] Error 1
make[1]: *** [/build/linux-6.1/Makefile:697: oldconfig] Error 2
make[1]: Leaving directory '/build/linux-6.1/build'
make: *** [Makefile:231: __sub-make] Error 2
```

This is the kernel script that causes the [error](https://sourcegraph.com/github.com/torvalds/linux/-/blob/scripts/Kconfig.include?L49%3A4=) and what is being [invoked](https://sourcegraph.com/github.com/torvalds/linux@7dd4b804e08041ff56c88bdd8da742d14b17ed25/-/blob/scripts/as-version.sh?L56=).

Interestingly calling the script manually with `./as-version.sh $(ccache_cc)` outputs `GNU 23900` with no errors. Seems to be something with the `CLANG_FLAGS` then?

This is an excerpt of my kernel derivation (full source is [here](https://github.com/jordanisaacs/kernel-module-flake/blob/3c140e991c6046e7c25d9f2ea3af361504575687/build/kernel.nix)):
```nix
    ((callPackage "${nixpkgs}/pkgs/os-specific/linux/kernel/manual-config.nix" {})
      {
        inherit src modDirVersion version kernelPatches configfile;
        inherit lib;

        stdenv = ccacheStdenv;
        ....
      })
    .overrideAttrs (old: {
      preConfigure = lib.optionalString ccache.enable ''
        export CCACHE_DIR=${ccache.dir}
        export CCACHE_UMASK=007
      '';
      ...
    })
```

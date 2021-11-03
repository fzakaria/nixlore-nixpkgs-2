From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 00:22:40 +0000
Message-ID: <144197.c958510108@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958510108
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review results on `aarch64-darwin` running Monterey:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/144197

1 package marked as broken and skipped:
nix-du

4 packages failed to build:
dydisnix nix-index nix-serve nix-simple-deploy

36 packages built:
bundix cabal2nix common-updater-scripts crate2nix dep2nix go2nix libnixxml lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-bundle nix-direnv nix-pin nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-template nix-update nix-update-source nix_2_3 nixos-generators nixos-rebuild nixos-shell nvfetcher prefetch-yarn-deps python38Packages.nix-kernel python39Packages.nix-kernel update-nix-fetchgit vgo2nix vulnix yarn2nix
```

Failures:
`nix-index`:
```
building '/nix/store/5x490d5hhgklxhlipaq6v96f13wd3wc7-nix-index-0.1.2.drv'...
builder for '/nix/store/5x490d5hhgklxhlipaq6v96f13wd3wc7-nix-index-0.1.2.drv' failed with exit code 101; last 10 log lines:
  
    System type:
    checking build system type... 
    --- stderr
    Invalid configuration `arm64-apple-darwin21.1.0': machine `arm64-apple' not recognized
    configure: error: /nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash /private/tmp/nix-build-nix-index-0.1.2.drv-0/source/target/aarch64-apple-darwin/release/build/lzma-sys-d0d6cb250ffc5c35/out/src/build-aux/config.sub arm64-apple-darwin21.1.0 failed
    thread 'main' panicked at 'assertion failed: try_run(cmd)', /private/tmp/nix-build-nix-index-0.1.2.drv-0/nix-index-0.1.2-vendor.tar.gz/lzma-sys/build.rs:182:5
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  warning: build failed, waiting for other jobs to finish...
  error: build failed
cannot build derivation '/nix/store/cil3zycv09mghjsjg7lr2hf00vdcv9hn-nix-index-0.1.2.drv': 1 dependencies couldn't be built
```

`nix-perl`:
```
building '/nix/store/58hzwmqyj75hlr6rdlzgc4fn5hqnb2f6-nix-perl-2.4.drv'...
builder for '/nix/store/58hzwmqyj75hlr6rdlzgc4fn5hqnb2f6-nix-perl-2.4.drv' failed with exit code 2; last 10 log lines:
  configure: creating ./config.status
  building
  build flags: SHELL=/nix/store/wbwcrf1g7ywmmw2lllc26r0zcdvassiq-bash-5.1-p8/bin/bash
    GEN    Makefile.config
    GEN    lib/Nix/Store.cc
    CXX    lib/Nix/Store.o
    LD     lib/Nix/Store.dylib
  ld: file not found: /System/Library/Frameworks/Security.framework/Versions/A/Security for architecture arm64
  clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
  make: *** [mk/lib.mk:117: lib/Nix/Store.dylib] Error 1
```

`libressl`:
```
building '/nix/store/v9x6zi8f3rcbkslmb88jzw5snxlvlap1-libressl-3.4.1.drv'...
builder for '/nix/store/v9x6zi8f3rcbkslmb88jzw5snxlvlap1-libressl-3.4.1.drv' failed with exit code 2; last 10 log lines:
  
  The following tests FAILED:
        3 - arc4randomforktest (Failed)
       48 - ssltest (Failed)
          49 - testdsa (Failed)
          50 - testenc (Failed)
          51 - testrsa (Failed)
          54 - tlstest (Failed)
  Errors while running CTest
  make: *** [Makefile:103: test] Error 8
cannot build derivation '/nix/store/52ijrzi7zhrml0s60q79lly9rikf84mg-dysnomia-0.10.1.drv': 1 dependencies couldn't be built
building '/nix/store/wvrsf24h1qni61kiz7jp2gs12977kd93-lisp-alexandria-20210807-git.drv'...
cannot build derivation '/nix/store/xpw6x1zbn3m4d5p6k3cyrnpza35hv9c0-disnix-0.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w80zwp39sxvdx95c0gbzm2d2r6zzvwsf-dydisnix-unstable-2020-11-02.drv': 1 dependencies couldn't be built
```

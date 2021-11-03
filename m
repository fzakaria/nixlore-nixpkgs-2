From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Wed, 03 Nov 2021 00:26:40 +0000
Message-ID: <144197.c958518123@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958518123
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review results on `x86_64-darwin` running Big Sur:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/144197

1 package marked as broken and skipped:
nix-du

3 packages failed to build:
dydisnix nix-serve nix-simple-deploy

38 packages built:
bundix cabal2nix common-updater-scripts crate2nix crystal2nix dep2nix go2nix libnixxml lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-bundle nix-direnv nix-index nix-pin nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-template nix-update nix-update-source nix_2_3 nixos-generators nixos-rebuild nixos-shell nvfetcher prefetch-yarn-deps python38Packages.nix-kernel python39Packages.nix-kernel update-nix-fetchgit vgo2nix vulnix yarn2nix
```

Failures:
`libressl`:
```
building '/nix/store/a1cyndqk62l94xvjxl8qm64581sjqgxl-libressl-3.4.1.drv'...
builder for '/nix/store/a1cyndqk62l94xvjxl8qm64581sjqgxl-libressl-3.4.1.drv' failed with exit code 2; last 10 log lines:

  The following tests FAILED:
        3 - arc4randomforktest (Failed)
       48 - ssltest (Failed)
          49 - testdsa (Failed)
          50 - testenc (Failed)
          51 - testrsa (Failed)
          54 - tlstest (Failed)
  Errors while running CTest
  make: *** [Makefile:103: test] Error 8
cannot build derivation '/nix/store/8vplvxkpb7ypmgdy2zks2ygk8n37nhac-dysnomia-0.10.1.drv': 1 dependencies couldn't be built
building '/nix/store/vm77dm3xnllanv77nrkssn17sqwrrmiv-lisp-alexandria-20210807-git.drv'...
cannot build derivation '/nix/store/l3lh6c56c2ssrh3pa655mb6ijcs1ly8s-disnix-0.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r62jb4ryqzr8j3kmfl28rcy5k93jw4sn-dydisnix-unstable-2020-11-02.drv': 1 dependencies couldn't be built
```

`nix-perl`:
```
building '/nix/store/r0g87q13nxx0vjilc89qfh0jkb3bydwr-nix-perl-2.4.drv'...
builder for '/nix/store/r0g87q13nxx0vjilc89qfh0jkb3bydwr-nix-perl-2.4.drv' failed with exit code 2; last 10 log lines:
  configure: creating ./config.status
  building
  build flags: SHELL=/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/bash
    GEN    Makefile.config
    GEN    lib/Nix/Store.cc
    CXX    lib/Nix/Store.o
    LD     lib/Nix/Store.dylib
  ld: file not found: /System/Library/Frameworks/Security.framework/Versions/A/Security for architecture x86_64
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make: *** [mk/lib.mk:117: lib/Nix/Store.dylib] Error 1
building '/nix/store/ilfzavxwzjxzjafgx3vmvhd13iq57gip-lisp-cl-emb-20190521-git.drv'...
cannot build derivation '/nix/store/75f937ziywrv1ny0nakpqpknnn2chrgw-perl-5.34.0-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v2nydhr5kg9g62y6v3nh3nw1k6x8xj11-nix-serve-0.2-e4675e3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gzmraxh8s5iv3zqk2s04zid4adcad0ll-nix-simple-deploy-0.2.2.drv': 1 dependencies couldn't be built
```

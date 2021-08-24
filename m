From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Tue, 24 Aug 2021 08:33:35 +0000
Message-ID: <134917.c904437524@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-904437524
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce, on commit `2ab7fa56b0afc689d122dea6c40f6fc53757ee71` I can successfully build `/nix/store/6iikrl8h2k84ig7lr1qz3s5qph4nmdgf-stdenv-linux`.

That's weird, it consistently fails on my machine (VM on Oracle Cloud). Maybe I'm doing something wrong.
```
$ nix-build -A pkgsCross.armv7l-hf-multiplatform.stdenv # after gc'ing the nix store
<...........................................................>
collect2: error: ld returned 1 exit status
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-9.3.0/gcc/cp/Make-lang.in:120: cc1plus] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [../../gcc-9.3.0/gcc/c/Make-lang.in:85: cc1] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-9.3.0/gcc/lto/Make-lang.in:81: lto1] Error 1
rm gcc.pod
make[3]: Leaving directory '/build/build/gcc'
make[2]: *** [Makefile:4707: all-stage2-gcc] Error 2
make[2]: Leaving directory '/build/build'
make[1]: *** [Makefile:22242: stage2-bubble] Error 2
make[1]: Leaving directory '/build/build'
make: *** [Makefile:22446: bootstrap] Error 2
builder for '/nix/store/k6piyjw0ryh0wmfwrgc8r548phlvwdgm-gcc-9.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/chdwab7x1d1zlg9asf27k0174l15jgbw-bootstrap-stage4-gcc-wrapper-9.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/653y3zrg5xd67knp0xamffzyvwlr7q9b-gcc-wrapper-9.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4j7as25f1rwpny8wkndbggqpdxc4rhia-perl-5.34.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jms2wkkqvxv258adcxxw1jv4n32fkpy7-perl-5.34.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vaza9mpcxbzd0m06s75h75v58sr029gx-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yw8ls0zscvh8v6csl7h22h6rzf6v9c8n-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nxy4vaww4zwvnw1h7zz1kim4mcfw2xjs-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-wrapper-10.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nyv9ayrqkkld1rabpx3hnnvm96b2zhbx-bash-4.4-p23.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iracvcm410920qa09sxa9rxfil4yzymr-bootstrap-stage4-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/avlx417zgbbf713lfly6k0hrgrv1yxxk-help2man-1.48.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d2il4s3jbg2l9nzdhq3id2bh31a27lnl-stdenv-linux.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d2il4s3jbg2l9nzdhq3id2bh31a27lnl-stdenv-linux.drv' failed
$ git status
On branch binutils-2.37
Your branch is up to date with 'origin/binutils-2.37'.

nothing to commit, working tree clean
$ git rev-parse HEAD
2ab7fa56b0afc689d122dea6c40f6fc53757ee71
$ uname -a
Linux aarch64-builder 5.10.50 #1-NixOS SMP Wed Jul 14 14:56:55 UTC 2021 aarch64 GNU/Linux
$ nix-build --version
nix-build (Nix) 2.3.15
```

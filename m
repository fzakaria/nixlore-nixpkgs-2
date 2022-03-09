From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.0.6 -> 11.0.7
Date: Wed, 09 Mar 2022 20:51:45 +0000
Message-ID: <163430.c1063359956@nixpkgs.nixlore.dev>
In-Reply-To: <163430@nixpkgs.nixlore.dev>
References: <163430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163430#issuecomment-1063359956
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as i686 is concerned it's this pre-existing `graphene-hardened-malloc` thing right?

right, the error I get is:
```console
nixpkgs$ NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A pkgsi686Linux.tor-browser-bundle-bin --max-jobs 1
...
building '/nix/store/j012kzk5knv9vancc81zc7dlgmianb6j-graphene-hardened-malloc-8.drv'...
unpacking sources
unpacking source archive /nix/store/iin4i1895pnmskskz7gi6kni3pacpmb3-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/m28cfj32dsshg5sn9xxnqblykmi1zfnf-bash-5.1-p12/bin/bash
gcc  -std=c11 -O3 -flto -fPIC -fvisibility=hidden -fno-plt -fstack-clash-protection -fstack-protector-strong -pipe -Wall -Wextra -Wcast-align=strict -Wcast-qual -Wwrite-strings -Werror -march=native -Wmissing-prototypes  -D_GNU_SOURCE -I include -DCONFIG_SEAL_METADATA=false -DZERO_ON_FREE=true -DWRITE_AFTER_FREE_CHECK=true -DSLOT_RANDOMIZE=true -DSLAB_CANARY=true -DSLAB_QUARANTINE_RANDOM_LENGTH=1 -DSLAB_QUARANTINE_QUEUE_LENGTH=1 -DCONFIG_EXTENDED_SIZE_CLASSES=true -DCONFIG_LARGE_SIZE_CLASSES=true -DGUARD_SLABS_INTERVAL=1 -DGUARD_SIZE_DIVISOR=2 -DREGION_QUARANTINE_RANDOM_LENGTH=256 -DREGION_QUARANTINE_QUEUE_LENGTH=1024 -DREGION_QUARANTINE_SKIP_THRESHOLD=33554432  -DFREE_SLABS_QUARANTINE_RANDOM_LENGTH=32 -DCONFIG_CLASS_REGION_SIZE=34359738368  -DN_ARENA=4 -DCONFIG_STATS=false  -c -o chacha.o chacha.c
In file included from chacha.h:4,
                 from chacha.c:5:
util.h:39:18: error: '__int128' is not supported on this target
   39 | typedef unsigned __int128 u128;
      |                  ^~~~~~~~
make: *** [<builtin>: chacha.o] Error 1
error: builder for '/nix/store/j012kzk5knv9vancc81zc7dlgmianb6j-graphene-hardened-malloc-8.drv' failed with exit code 2;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > build flags: SHELL=/nix/store/m28cfj32dsshg5sn9xxnqblykmi1zfnf-bash-5.1-p12/bin/bash
       > gcc  -std=c11 -O3 -flto -fPIC -fvisibility=hidden -fno-plt -fstack-clash-protection -fstack-protector-strong -pipe -Wall -Wextra -Wcast-align=strict -Wcast-qual -Wwrite-strings -Werror -march=native -Wmissing-prototypes  -D_GNU_SOURCE -I include -DCONFIG_SEAL_METADATA=false -DZERO_ON_FREE=true -DWRITE_AFTER_FREE_CHECK=true -DSLOT_RANDOMIZE=true -DSLAB_CANARY=true -DSLAB_QUARANTINE_RANDOM_LENGTH=1 -DSLAB_QUARANTINE_QUEUE_LENGTH=1 -DCONFIG_EXTENDED_SIZE_CLASSES=true -DCONFIG_LARGE_SIZE_CLASSES=true -DGUARD_SLABS_INTERVAL=1 -DGUARD_SIZE_DIVISOR=2 -DREGION_QUARANTINE_RANDOM_LENGTH=256 -DREGION_QUARANTINE_QUEUE_LENGTH=1024 -DREGION_QUARANTINE_SKIP_THRESHOLD=33554432  -DFREE_SLABS_QUARANTINE_RANDOM_LENGTH=32 -DCONFIG_CLASS_REGION_SIZE=34359738368  -DN_ARENA=4 -DCONFIG_STATS=false  -c -o chacha.o chacha.c
       > In file included from chacha.h:4,
       >                  from chacha.c:5:
       > util.h:39:18: error: '__int128' is not supported on this target
       >    39 | typedef unsigned __int128 u128;
       >       |                  ^~~~~~~~
       > make: *** [<builtin>: chacha.o] Error 1
       For full logs, run 'nix log /nix/store/j012kzk5knv9vancc81zc7dlgmianb6j-graphene-hardened-malloc-8.drv'.
error: 1 dependencies of derivation '/nix/store/z6pnrbk191kyc6qhvb66baa03w1lbpfz-tor-browser-bundle-bin-11.0.7.drv' failed to build
```
This is correct as there simply isn't `__int128` on 32-bit. Not sure what to do about it though.

> I built `legacyPackages.i686-linux.tor-browser-bundle-bin.src` and it's good to go.

Correct, I did:
```console
nixpkgs$ nix-build -A pkgsi686Linux.tor-browser-bundle-bin.src
/nix/store/dmlqja99pf5qmh9g56v2054gh1s8v1vp-tor-browser-linux32-11.0.7_en-US.tar.xz
```
@lourkeur If you can, maybe it would be good to also add the security label.

From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.stable: 455.45.01 -> 460.32.03
Date: Sun, 10 Jan 2021 11:53:25 +0000
Message-ID: <108795.c757463683@nixpkgs.nixlore.dev>
In-Reply-To: <108795@nixpkgs.nixlore.dev>
References: <108795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108795#issuecomment-757463683
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version bump seems to have broken `passthru.settings`:

```
nix-build -A linuxPackages.nvidia_x11.passthru.settings
this derivation will be built:
  /nix/store/4dbvnmar7mgsnpklf6jn1kly02wqf5g1-nvidia-settings-460.27.04.drv
building '/nix/store/4dbvnmar7mgsnpklf6jn1kly02wqf5g1-nvidia-settings-460.27.04.drv'...
unpacking sources
unpacking source archive /nix/store/5cjb5wqp5jxmdhzldxmpywsc9gq048i6-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: -j16 -l16 SHELL=/nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash NV_USE_BUNDLED_LIBJANSSON=0
make[1]: Entering directory '/build/source/src'
/nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash: _out/Linux_x86_64/antialias.png.h: No such file or directory
make[1]: *** [Makefile:320: _out/Linux_x86_64/antialias.png.h] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:23: all] Error 2
error: --- Error ----------------------------------------------------- nix-build
builder for '/nix/store/4dbvnmar7mgsnpklf6jn1kly02wqf5g1-nvidia-settings-460.27.04.drv' failed with exit code 2; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  build flags: -j16 -l16 SHELL=/nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash NV_USE_BUNDLED_LIBJANSSON=0
  make[1]: Entering directory '/build/source/src'
  /nix/store/zcl19h06322c3kss6bvf05w2pxg4kfll-bash-4.4-p23/bin/bash: _out/Linux_x86_64/antialias.png.h: No such file or directory
  make[1]: *** [Makefile:320: _out/Linux_x86_64/antialias.png.h] Error 1
  make[1]: *** Waiting for unfinished jobs....
  make[1]: Leaving directory '/build/source/src'
  make: *** [Makefile:23: all] Error 2
```

From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 30 May 2021 05:49:27 +0000
Message-ID: <116274.c850945895@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-850945895
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 please fix the hash mismatch:

```ShellSession
$ nix-build --show-trace -E 'with import ./. { }; hello.override { stdenv = stdenvUutilsCoreutils; }'
# lots of build output....
# ...
hash mismatch in fixed-output derivation '/nix/store/5yrxdq7ig5rbmy9b9kkxyialfd0042zg-uutils-coreutils-unstable-2021-05-25-vendor.tar.gz':
  wanted: sha256:1ww75scv4xxi4w0lkxl49rq3lm0smwdj5fdbibmznyl65j0g0c35
  got:    sha256:1y361n76nyr1nwx2i2gzk8vf04ghqfxkx649a02y7s207qpmcp8z
cannot build derivation '/nix/store/ff1pf4dls1i17lcspmgf89ab079d0ms9-uutils-coreutils-unstable-2021-05-25.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4gh5bw6lsydr2vicv82d58fqrbka1iz3-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jsyrb4c8y9vyfxaixbw0hjvm5awn5mzz-hello-2.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jsyrb4c8y9vyfxaixbw0hjvm5awn5mzz-hello-2.10.drv' failed
```

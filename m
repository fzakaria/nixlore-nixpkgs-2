From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openssl mingw fix
Date: Sat, 02 Jan 2021 23:38:08 +0000
Message-ID: <108170.c753544006@nixpkgs.nixlore.dev>
In-Reply-To: <108170@nixpkgs.nixlore.dev>
References: <108170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108170#issuecomment-753544006
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this locally, but there seems to be a patch gone missing:

```
❯ nix-build -A pkgs.pkgsCross.mingwW64.openssl_1_1
these derivations will be built:
  /nix/store/a12yra4nkkgcmigsq9h6qnx8ydi74ad9-stdenv-linux.drv
  /nix/store/3iw31akfh9h4455dhs6snmdz2k2l827f-mingw-w64-6.0.0-x86_64-w64-mingw32-headers.drv
  /nix/store/43l438jsccs6v3z31jjyzdyqyq8a4j9j-x86_64-w64-mingw32-binutils-2.34.drv
  /nix/store/jq4xbnxrip310cbj2hxazh96xmlf2p5q-x86_64-w64-mingw32-binutils-wrapper-2.34.drv
  /nix/store/k4spm1bmj8cwxg3hnz2yil3hncw95ghh-x86_64-w64-mingw32-stage-static-gcc-debug-10.2.0.drv
  /nix/store/wc8g0a8n3di1ybn898bmf956k30y94gm-x86_64-w64-mingw32-stage-static-gcc-debug-wrapper-10.2.0.drv
  /nix/store/gq1dix827kik7m81vqflz09wv3m4m42m-stdenv-linux.drv
  /nix/store/sym3i6lb0gk3w8zdh97p574vkb76gcis-mingw-w64-6.0.0-x86_64-w64-mingw32.drv
  /nix/store/q1n84n2g1h7vg5pxzw9bjb0mwk5zgwn8-x86_64-w64-mingw32-binutils-wrapper-2.34.drv
  /nix/store/0n81lj0ypj4afr6ciml7jh6h2hb5gkv8-x86_64-w64-mingw32-stage-static-gcc-debug-wrapper-10.2.0.drv
  /nix/store/cf9i2f70dwipk6mx3gscgv7drnswbkhk-stdenv-linux.drv
  /nix/store/1hmw26bphrsh5xw17hykxz10abif5k3y-mcfgthreads-git-x86_64-w64-mingw32.drv
  /nix/store/v6ahf53lbv7zgxdxh6lwwnif4i7934rc-9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch.drv
  /nix/store/m4xaqmy5g4xd71dbxqmp4qz37q7a894q-x86_64-w64-mingw32-stage-final-gcc-debug-10.2.0.drv
  /nix/store/sh4dw58v41f2nzi6s0ylwj60i2lglx8z-x86_64-w64-mingw32-stage-final-gcc-debug-wrapper-10.2.0.drv
  /nix/store/n5jsh4xymd8qrmciinqkxxkpq9jsvgvg-stdenv-linux.drv
  /nix/store/pr4g43p07pcj49ldcqimnwnnbc6q0bb9-openssl-1.1.1i-x86_64-w64-mingw32.drv
building '/nix/store/v6ahf53lbv7zgxdxh6lwwnif4i7934rc-9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch.drv'...
building '/nix/store/43l438jsccs6v3z31jjyzdyqyq8a4j9j-x86_64-w64-mingw32-binutils-2.34.drv'...
building '/nix/store/a12yra4nkkgcmigsq9h6qnx8ydi74ad9-stdenv-linux.drv'...
building '/nix/store/3iw31akfh9h4455dhs6snmdz2k2l827f-mingw-w64-6.0.0-x86_64-w64-mingw32-headers.drv'...
unpacking sources
unpacking source archive /nix/store/3n4i0m7s953lh0si9j9zl10i2xy8cmka-mingw-w64-v6.0.0.tar.bz2
unpacking sources
unpacking source archive /nix/store/pp6qa6cd4scy76dinpgic0g6vfz6g472-binutils-2.34.tar.bz2

trying https://raw.githubusercontent.com/lhmouse/MINGW-packages/740f233da00c4fb5bcc225b2e29768824bcecc58/mingw-w64-gcc-git/9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download 9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch from any mirror
builder for '/nix/store/v6ahf53lbv7zgxdxh6lwwnif4i7934rc-9000-gcc-10-branch-Added-mcf-thread-model-support-from-mcfgthread.patch.drv' failed with exit code 1
cannot build derivation '/nix/store/m4xaqmy5g4xd71dbxqmp4qz37q7a894q-x86_64-w64-mingw32-stage-final-gcc-debug-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sh4dw58v41f2nzi6s0ylwj60i2lglx8z-x86_64-w64-mingw32-stage-final-gcc-debug-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n5jsh4xymd8qrmciinqkxxkpq9jsvgvg-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pr4g43p07pcj49ldcqimnwnnbc6q0bb9-openssl-1.1.1i-x86_64-w64-mingw32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pr4g43p07pcj49ldcqimnwnnbc6q0bb9-openssl-1.1.1i-x86_64-w64-mingw32.drv' failed
```

Also, it's probably easier to not nixpkgs-fmt `openssl/default.nix`, given this is a minor edit.

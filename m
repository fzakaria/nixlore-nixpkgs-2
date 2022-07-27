From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/platforms.nix: use "32" instead of "o32" for mips32 ABI
Date: Wed, 27 Jul 2022 20:45:55 +0000
Message-ID: <170736.c1197349109@nixpkgs.nixlore.dev>
In-Reply-To: <170736@nixpkgs.nixlore.dev>
References: <170736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170736#issuecomment-1197349109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah Hydra will be fine.

```
nix@moore:/git/nixpkgs$ nix-instantiate pkgs/top-level/release-cross.nix -A bootstrapTools.mipsel-linux-gnu
/nix/store/b6d509dr6anhc46q7ggnzkcn2a7dpfbn-binutils-mipsel-unknown-linux-gnu-2.38.drv
/nix/store/d3q6wxfsfqdqz66rykrmfdrym8yac7sp-gcc-debug-mipsel-unknown-linux-gnu-10.4.0.drv
/nix/store/g2aii8hfmy18xjagbip25p9sigxjic5c-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu.drv
/nix/store/wsgr73yzvjmj7rcg6izvv1iml998bcpg-busybox-mipsel-unknown-linux-gnu-1.35.0.drv
/nix/store/xk24cqi2fns7shi2xi7nwh3g7rqzyvkg-coreutils-mipsel-unknown-linux-gnu-9.1.drv
/nix/store/1292868idj07b8qmagk4qyq11ygqy6wj-stdenv-bootstrap-tools-mipsel-unknown-linux-gnu.drv
/nix/store/n50lqs93nxr3kffmw5z19ar0r1rgh3zd-gnutar-mipsel-unknown-linux-gnu-1.34.drv
/nix/store/nvl5dzg752jzrpnan9c0chv9rpd2i77y-bootstrap-tools.drv
/nix/store/j8c9bjpxdijpl56k93y34qz66jn0fbjq-test-bootstrap-tools.drv
```

(I reordered the lines above)  The last two derivations can only be built on `host==build`.

However this will work:

```
nix-instantiate pkgs/top-level/release-cross.nix -A bootstrapTools.mipsel-linux-gnu | grep -v 'tools.drv' | xargs nix build -L
```

Also,

```
nix show-derivation /nix/store/j8c9bjpxdijpl56k93y34qz66jn0fbjq-test-bootstrap-tools.drv | grep system
    "system": "mipsel-linux",
      "system": "mipsel-linux"
```

I think there's something in the `hydraJob` machinery that makes sure it skips jobs where `drv.system!=builtins.currentSystem` since these can never be expected to work correctly.

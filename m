From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build vaultwarden: "it requires rustc 1.57 or newer"
Date: Tue, 16 Nov 2021 07:05:43 +0000
Message-ID: <146215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146215
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

vaultwarden does not build.

The build started failing with the merge of staging-next in 64065d76f434457073f5d255a3246658119e08ed.

It builds fine in the previous commit 49b08e49195fdb17b5999a0695497765985c451e.

### Steps To Reproduce

Run NixOS 21.11-pre; set nixpkgs to master,

```
at@dev:/home/at/code/system/nixpkgs:e2c7d2b885a3be8392f385eb5d31170b0cfdce9f# git checkout origin/master
HEAD is now at e2c7d2b885a Merge pull request #145740 from alyssais/apr-cross

at@dev:/home/at/code/system/nixpkgs:e2c7d2b885a3be8392f385eb5d31170b0cfdce9f# nix-env -iA vaultwarden
installing 'vaultwarden-1.23.0'
this derivation will be built:
  /nix/store/s5zxpmdipk7alv7j4810v5z4kc3bf5yz-vaultwarden-1.23.0.drv
these 8 paths will be fetched (12.17 MiB download, 70.69 MiB unpacked):
  /nix/store/5xjawi9k0wrbgcvgbd73i5b97gxh98xx-systemd-minimal-249.5
  /nix/store/6spdsyl5sq88mnc8nw4g9wfjm5hy0srs-kmod-29
  /nix/store/f2sgh54b78c3qfwx8qmhklq560zv6ml8-git-2.33.1
  /nix/store/fbk01swjnwhmjaraa7vl9k1s4dhfrmgc-openssh-8.8p1
  /nix/store/ndlfi1rcrwranvkl7kprbzkzk5adr70z-cargo-check-hook.sh
  /nix/store/r247fdhykfb2rxg24l3hnjlljz0iwdgh-cargo-1.56.1
  /nix/store/xzl2876i7cg4xn1xy9yyh71cmmjvnpaa-cargo-build-hook.sh
  /nix/store/z04jwlv053spabp2nmlyyps24zszssd8-libfido2-1.8.0
copying path '/nix/store/r247fdhykfb2rxg24l3hnjlljz0iwdgh-cargo-1.56.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6spdsyl5sq88mnc8nw4g9wfjm5hy0srs-kmod-29' from 'https://cache.nixos.org'...
copying path '/nix/store/5xjawi9k0wrbgcvgbd73i5b97gxh98xx-systemd-minimal-249.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ndlfi1rcrwranvkl7kprbzkzk5adr70z-cargo-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xzl2876i7cg4xn1xy9yyh71cmmjvnpaa-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/z04jwlv053spabp2nmlyyps24zszssd8-libfido2-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fbk01swjnwhmjaraa7vl9k1s4dhfrmgc-openssh-8.8p1' from 'https://cache.nixos.org'...
copying path '/nix/store/f2sgh54b78c3qfwx8qmhklq560zv6ml8-git-2.33.1' from 'https://cache.nixos.org'...
building '/nix/store/s5zxpmdipk7alv7j4810v5z4kc3bf5yz-vaultwarden-1.23.0.drv'...
unpacking sources
unpacking source archive /nix/store/mpg93qagnn41jvgbpfd7xhb52k12sqrm-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/wad8878r6mpd0a7x4d1r8q4xw5rchkzc-vaultwarden-1.23.0-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/vaultwarden-1.23.0-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release --features sqlite
error: package `vaultwarden v1.0.0 (/build/source)` cannot be built because it requires rustc 1.57 or newer, while the currently active rustc version is 1.56.1
error: builder for '/nix/store/s5zxpmdipk7alv7j4810v5z4kc3bf5yz-vaultwarden-1.23.0.drv' failed with exit code 101;
       last 10 log lines:
       > Finished cargoSetupPostUnpackHook
       > patching sources
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source//Cargo.lock and /build/vaultwarden-1.23.0-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > configuring
       > building
       > Executing cargoBuildHook
       > ++ env CC_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/276p5pgfjf9ia9jljgkbmb7zky73p5ag-gcc-wrapper-10.3.0/bin/c++ cargo build -j 8 --target x86_64-unknown-linux-gnu --frozen --release --features sqlite
       > error: package `vaultwarden v1.0.0 (/build/source)` cannot be built because it requires rustc 1.57 or newer, while the currently active rustc version is 1.56.1
       For full logs, run 'nix log /nix/store/s5zxpmdipk7alv7j4810v5z4kc3bf5yz-vaultwarden-1.23.0.drv'.
```

### Notify maintainers

cc @msteen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146215

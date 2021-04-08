From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 08 Apr 2021 18:56:36 +0000
Message-ID: <115841.c816065147@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#issuecomment-816065147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 ofborg still fails but I am not sure why:

```
install flags: SHELL=/nix/store/wq541npf2ni6gcwdwpjm8m01kdvycfkg-bash-4.4-p23/bin/bash install
  /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl//bin/ash -> busybox
  /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl//bin/sh -> busybox
patching script interpreter paths in /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl/default.script
/nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl/default.script: interpreter directive changed from "#!/bin/sh" to "/nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl/bin/sh"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl
shrinking /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl/bin/busybox
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
aarch64-unknown-linux-musl-strip is /nix/store/ygzwsvvxv336im1mi019ikp6si8j6ijc-aarch64-unknown-linux-musl-binutils-2.35.1/bin/aarch64-unknown-linux-musl-strip
stripping (with command aarch64-unknown-linux-musl-strip and flags -S) in /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl/bin 
patching script interpreter paths in /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl
checking for references to /build/ in /nix/store/73ml7a20janvsmnmg0xyvvj0vgwpaz6r-busybox-1.32.1-aarch64-unknown-linux-musl...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
error: 5 dependencies of derivation '/nix/store/j5f8y0mq9vlvf0qjq1iwjwwv2rkr7dga-nix-2.3.10.drv' failed to build
error: 3 dependencies of derivation '/nix/store/9lw3b09j20g9b39mnlp31b04qrncdi0m-pcsclite-1.9.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ijq7f1z6sfi76mwqr2zhmh8j6qv6ql46-util-linux-2.36.1.drv' failed to build
error: 8 dependencies of derivation '/nix/store/7q77c2az5mqfbbkjgmid64i15qlgmfky-aws-sdk-cpp-1.8.121.drv' failed to build
error: build of '/nix/store/7q77c2az5mqfbbkjgmid64i15qlgmfky-aws-sdk-cpp-1.8.121.drv', '/nix/store/9lw3b09j20g9b39mnlp31b04qrncdi0m-pcsclite-1.9.1.drv', '/nix/store/ijq7f1z6sfi76mwqr2zhmh8j6qv6ql46-util-linux-2.36.1.drv', '/nix/store/j5f8y0mq9vlvf0qjq1iwjwwv2rkr7dga-nix-2.3.10.drv', '/nix/store/z564jpg8khis8i21gh0bnmpsgc6gfp42-lvm2-2.03.11.drv' failed
```

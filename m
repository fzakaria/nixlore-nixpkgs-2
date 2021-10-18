From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lesspipe doesn't cross-compile
Date: Mon, 18 Oct 2021 18:58:49 +0000
Message-ID: <142119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142119
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-build -A  pkgsCross.aarch64-multiplatform.lesspipe` fails:

```
these derivations will be built:
  /nix/store/cqm9pa2pqd8ghzaz4qb9pkhgpl9zk8sp-lesspipe-aarch64-unknown-linux-gnu-1.85.drv
building '/nix/store/cqm9pa2pqd8ghzaz4qb9pkhgpl9zk8sp-lesspipe-aarch64-unknown-linux-gnu-1.85.drv'...
unpacking sources
unpacking source archive /nix/store/kdzxb1wwzgjx65ajs3f5g8vrfqyq4i8i-source
source root is source
patching sources
applying patch /nix/store/ddmjrpl648ablaxdjii94gx49h3fdx2j-fix-paths.patch
patching file lesspipe.sh.in
Hunk #1 succeeded at 48 with fuzz 1.
Hunk #2 succeeded at 687 with fuzz 1 (offset 141 lines).
updateAutotoolsGnuConfigScriptsPhase
configuring
patching script interpreter paths in .
./lesspipe.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash"
configure flags: --prefix=/nix/store/hy0ck5vkwls2wjqm26qnfzxj502ajkjx-lesspipe-aarch64-unknown-linux-gnu-1.85 --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
/nix/store/36radwm4zv0ms8qpqss74g5msmncyg0r-stdenv-linux/setup: ./configure: /usr/bin/env: bad interpreter: No such file or directory
builder for '/nix/store/cqm9pa2pqd8ghzaz4qb9pkhgpl9zk8sp-lesspipe-aarch64-unknown-linux-gnu-1.85.drv' failed with exit code 126
error: build of '/nix/store/cqm9pa2pqd8ghzaz4qb9pkhgpl9zk8sp-lesspipe-aarch64-unknown-linux-gnu-1.85.drv' failed
```

`less` configured with `lesspipe` is default since d7caefe891d34de1bc0a8cb0aa8a7ad5e8bfc695. 

As `lesspipe doesn't build, this breaks cross-compilation of NixOS closures.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A  pkgsCross.aarch64-multiplatform.lesspipe`

cc @NixOS/mobile-nixos @NixOS/exotic-platform-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142119

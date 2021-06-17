From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hashable fails to cross-compile due to dos2unix
Date: Thu, 17 Jun 2021 15:59:55 +0000
Message-ID: <127232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127232
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ LC_ALL=C NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/830ef6422f643d5c639fd79bca834c726787ec51.tar.gz nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform-musl.pkgsStatic.haskellPackages.hashable
these derivations will be built:
  /nix/store/8rj3xfq3bgq2aq96n6n712cab1qsd3gx-hashable-1.3.0.0-aarch64-unknown-linux-musl.drv
building '/nix/store/8rj3xfq3bgq2aq96n6n712cab1qsd3gx-hashable-1.3.0.0-aarch64-unknown-linux-musl.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/dv3yajfq1hggx2px1is963a4spayyb32-aarch64-unknown-linux-musl-ghc-8.10.4.
unpacking sources
unpacking source archive /nix/store/vr120dzx21zxklwmmwmd9qvd9nm1qai8-hashable-1.3.0.0.tar.gz
source root is hashable-1.3.0.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file hashable-1.3.0.0/tests/Regress/Mmap.hsc
patching sources
Replace Cabal file with edited version from mirror://hackage/hashable-1.3.0.0/revision/2.cabal.
/nix/store/9s2rp2sqjkv5nzk01hk5qh1fiz1yyjha-stdenv-linux/setup: line 83: /nix/store/lwhyx0wakc9arm4288d7rf8y81fr1580-dos2unix-static-aarch64-unknown-linux-musl-7.4.2/bin/dos2unix: cannot execute binary file: Exec format error
builder for '/nix/store/8rj3xfq3bgq2aq96n6n712cab1qsd3gx-hashable-1.3.0.0-aarch64-unknown-linux-musl.drv' failed with exit code 126
error: build of '/nix/store/8rj3xfq3bgq2aq96n6n712cab1qsd3gx-hashable-1.3.0.0-aarch64-unknown-linux-musl.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127232

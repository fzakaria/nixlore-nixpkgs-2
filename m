From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Fri, 04 Jun 2021 06:58:02 +0000
Message-ID: <106759.c854414657@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-854414657
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just dropping in to confirm @misuzu's results. `aarch64-linux` -> `armv7l-linux` doesn't compile on `master` or `nixos-21.05`
```
306aefd9fc015c32dfcfcffcc301f362fb996201 is the first bad commit
commit 306aefd9fc015c32dfcfcffcc301f362fb996201
Author: Bernardo Meurer <bernardo@meurer.org>
Date:   Mon Jan 4 19:52:46 2021 -0800

    binutils: 2.34 -> 2.35.1

 pkgs/development/tools/misc/binutils/default.nix    | 10 ++--------
 .../tools/misc/binutils/no-plugins.patch            | 21 ---------------------
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/binutils/no-plugins.patch
```
`git bisect log`
```
$ git bisect log
git bisect start
# good: [9f05c50be198a396eb6c555fc239a2e0da42c9a5] libarchive: Fix Windows build
git bisect good 9f05c50be198a396eb6c555fc239a2e0da42c9a5
# bad: [2e88b6f989d35e279b65c5c8831b1a3a667a56dc] Merge pull request #125554 from mweinelt/polkit
git bisect bad 2e88b6f989d35e279b65c5c8831b1a3a667a56dc
# bad: [c3fbb346ae93c6cef3a460b6f6295573a5eb28f7] Merge pull request #111887 from TredwellGit/libreoffice-fresh
git bisect bad c3fbb346ae93c6cef3a460b6f6295573a5eb28f7
# good: [baf2814f48cfb2fec0a045722609bb2c659929d1] redis: disable systemd in musl build
git bisect good baf2814f48cfb2fec0a045722609bb2c659929d1
# good: [3f132c79acc12133589cafacad28ad8d7baccf3e] Merge pull request #108536 from SuperSandro2000/small-fixes
git bisect good 3f132c79acc12133589cafacad28ad8d7baccf3e
# bad: [163d758979ff922327b9fb11cdff965b3933d8dc] Merge pull request #110209 from r-ryantm/auto-update/php-psalm
git bisect bad 163d758979ff922327b9fb11cdff965b3933d8dc
# good: [195c3acf8f846b9b28f75690062d7a284e754bd4] Merge pull request #86912 from iblech/patch-15
git bisect good 195c3acf8f846b9b28f75690062d7a284e754bd4
# bad: [ef2abc20bc08546fa4dc55a14dab96a3d3f62981] Merge master into staging-next
git bisect bad ef2abc20bc08546fa4dc55a14dab96a3d3f62981
# good: [b153e63f07c9f88490c710bede0adc8c4e542774] pythonPackages.sphinxcontrib-bibtex: Disable tests, add maintainer, cleanups
git bisect good b153e63f07c9f88490c710bede0adc8c4e542774
# good: [1afec6062749abd6cb20916e9391a75931deb6ad] Merge pull request #95274 from misuzu/qemu-iscsi
git bisect good 1afec6062749abd6cb20916e9391a75931deb6ad
# good: [abaefba36c185897aca6ac915b633148a45dfb80] python37Packages.google-cloud-bigquery: 2.6.1 -> 2.6.2
git bisect good abaefba36c185897aca6ac915b633148a45dfb80
# bad: [5114061fa1ea2963a1daaa6640d61983ebde5337] Merge pull request #107594 from ehmry/stdenv-cross-llvm
git bisect bad 5114061fa1ea2963a1daaa6640d61983ebde5337
# good: [236384f0a16bccf92f030300ff42d4530fbfeddc] libxkbcommon: 0.10.0 -> 1.0.3
git bisect good 236384f0a16bccf92f030300ff42d4530fbfeddc
# good: [641cbc17b1c3379981bff06d788dba86e98a78a1] Merge pull request #108825 from TredwellGit/openjpeg
git bisect good 641cbc17b1c3379981bff06d788dba86e98a78a1
# good: [38472ca27bf5d333da8acd9162064857a7e14fdb] Merge pull request #102168 from FRidh/qt515
git bisect good 38472ca27bf5d333da8acd9162064857a7e14fdb
# bad: [bfb627d78f25de2ccf9e2af46e500d0030d3abe7] gpgme: 1.15.0 -> 1.15.1
git bisect bad bfb627d78f25de2ccf9e2af46e500d0030d3abe7
# bad: [306aefd9fc015c32dfcfcffcc301f362fb996201] binutils: 2.34 -> 2.35.1
git bisect bad 306aefd9fc015c32dfcfcffcc301f362fb996201
# good: [0934b7077c651bffd9c6c72cc4cc9a13efa25846] qt5-packages.nix: fix title
git bisect good 0934b7077c651bffd9c6c72cc4cc9a13efa25846
# first bad commit: [306aefd9fc015c32dfcfcffcc301f362fb996201] binutils: 2.34 -> 2.35.1
```

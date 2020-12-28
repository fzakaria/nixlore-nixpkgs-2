From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] autoconf: 2.69 -> 2.70
Date: Mon, 28 Dec 2020 18:45:20 +0000
Message-ID: <106663.c751825641@nixpkgs.nixlore.dev>
In-Reply-To: <106663@nixpkgs.nixlore.dev>
References: <106663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106663#issuecomment-751825641
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `hidapi` (a dependency of `openssh`) cross-build (`pkgsCross.aarch64-multiplatform.hidapi`)
```
these derivations will be built:
  /nix/store/952z8zv4j0m9nl41dwv29csl15zim6vk-hidapi-0.10.1-armv6l-unknown-linux-gnueabihf.drv
building '/nix/store/952z8zv4j0m9nl41dwv29csl15zim6vk-hidapi-0.10.1-armv6l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/p8nb0nlfffkl9ks12qqlrvc9zgsfvn91-source
source root is source
patching sources
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
configure.ac:16: error: AC_CONFIG_MACRO_DIR can only be used once
./lib/autoconf/general.m4:1969: AC_CONFIG_MACRO_DIR is expanded from...
configure.ac:16: the top level
autom4te: error: /nix/store/h79jdfbmk9kzb4zyh1vs035z3w62cva6-gnum4-1.4.18/bin/m4 failed with exit status: 1
aclocal: error: /nix/store/c1crh9yn453zm3kyvl3zy6j3nbmxna26-autoconf-2.70/bin/autom4te failed with exit status: 1
autoreconf: error: aclocal failed with exit status: 1
builder for '/nix/store/952z8zv4j0m9nl41dwv29csl15zim6vk-hidapi-0.10.1-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/952z8zv4j0m9nl41dwv29csl15zim6vk-hidapi-0.10.1-armv6l-unknown-linux-gnueabihf.drv' failed
```

```
git bisect start
# bad: [8106eefd9851d3246ae0b355386444abe4d9b8f4] Merge remote-tracking branch 'origin/master' into nixpkgs-cross-fixes
git bisect bad 8106eefd9851d3246ae0b355386444abe4d9b8f4
# good: [4b210ca92afaba35a2f17bbd1db534f33ffa1d9f] Merge pull request #107282 from 0x4A6F/master-dasel
git bisect good 4b210ca92afaba35a2f17bbd1db534f33ffa1d9f
# bad: [b9ede6493f7871d0cd7df6a666fdaf37762ba0f3] iproute2: Update the source hash
git bisect bad b9ede6493f7871d0cd7df6a666fdaf37762ba0f3
# bad: [5586017246edebf348cf0e3e120318138a94f04e] eid-mw: use autoconf 2.69
git bisect bad 5586017246edebf348cf0e3e120318138a94f04e
# bad: [7787b860b99391f3cd18e2c9c1bf892682cc21ad] libcryptui: use autoconf 2.69
git bisect bad 7787b860b99391f3cd18e2c9c1bf892682cc21ad
# bad: [cb87a87ec96673e18d19de9028220eab39a3fae0] hidapi: use autoconf 2.69
git bisect bad cb87a87ec96673e18d19de9028220eab39a3fae0
# good: [e7b88d10a3426924008ec16fe4e56e61287fa5ed] Merge pull request #105817 from primeos/mesa-next
git bisect good e7b88d10a3426924008ec16fe4e56e61287fa5ed
# bad: [3f42dfe7d9b0e2cc1485cede6e82b59b09d60838] autoconf: 2.69 -> 2.70
git bisect bad 3f42dfe7d9b0e2cc1485cede6e82b59b09d60838
# good: [c434c60b3957f8599c4bfd59b56f24326492d8c9] autoconf270: init at 2.70
git bisect good c434c60b3957f8599c4bfd59b56f24326492d8c9
# first bad commit: [3f42dfe7d9b0e2cc1485cede6e82b59b09d60838] autoconf: 2.69 -> 2.70
```

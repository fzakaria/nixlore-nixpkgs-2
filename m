From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mariadb: fix musl, make Numa optional; pmdk: remove
Date: Mon, 06 Feb 2023 18:41:14 +0000
Message-ID: <214981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214981
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MariaDB:
* fix musl
* remove pmdk support
* make Numa optional
  It's only used by large servers. Most users don't have hardware that require Numa. Whoever needs it can use from the flag. Should it be documented? Where (specifically)?

pmdk: remove
  * No further support or maintenance planned by upstream.
     https://pmem.io/blog/2022/11/update-on-pmdk-and-our-long-term-support-strategy/
  * Alpine removed pmdk package:
     https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/43663
  * pmdk is broken for Musl: https://github.com/pmem/pmdk/issues/4157

References:
  - AUR: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=mariadb-git
  - Alpine: https://git.alpinelinux.org/aports/tree/main/mariadb/APKBUILD

Cherry-pick is merged to Haskell:
  * haskellPackages.hslua-core:
    -  #214942

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214981
base-commit: 2e4cb39214ce0465f04af41d234ab6231c47a680

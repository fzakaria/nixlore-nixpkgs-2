From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-language-server: Build fails on GHC 8.10.*
Date: Fri, 11 Sep 2020 08:27:29 +0000
Message-ID: <97743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97743
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`data-tree-print`, a nested dependency, requires `base` < 4.1.14.

**To Reproduce**
```
$ nix-shell -p haskell.packages.ghc8102.haskell-language-server
...
Configuring data-tree-print-0.1.0.2...
...
Setup: Encountered missing or private dependencies:
base >=4.8 && <4.14

builder for '/nix/store/r64ljzwip4kbs7028zikybbzfywbshm1-data-tree-print-0.1.0.2.drv' failed with exit code 1
cannot build derivation '/nix/store/993w8c1b6rv4zf6kb30xl08qmvrlkb8g-brittany-0.12.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kykvvrh65s2bfd9l3w4bdyva4bjzrhl9-haskell-language-server-0.4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kykvvrh65s2bfd9l3w4bdyva4bjzrhl9-haskell-language-server-0.4.0.0.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97743

From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `musl`'s `fontforge` produce different fonts than `glibc`'s
Date: Fri, 27 Aug 2021 22:52:08 +0000
Message-ID: <135975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135975
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`musl`'s `fontforge` produce different fonts than `glibc`'s
this could be a symptom of a larger `musl` problem

### Steps To Reproduce
```
# nix hash-path --type sha256 --base32 $(nix-build -E '
  with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/master.tar.gz) {});
  [ dejavu_fonts.full-ttf
    pkgsi686Linux.dejavu_fonts.full-ttf
    pkgsStatic.dejavu_fonts
  ]')

15b6dd47qi02xn4www097dhkmw5z8jf5ww150pzgqz0cr5ims5hq
15b6dd47qi02xn4www097dhkmw5z8jf5ww150pzgqz0cr5ims5hq
06binj4132bhx6z2qgj9jydx2lz3zz52x113hvqds3pf3556j9sd
```

### Expected behavior
the same hashes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135975

From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghc on musl: Crude hack to allow integer-simple
Date: Sat, 18 Sep 2021 14:32:57 +0000
Message-ID: <138429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138429
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per discussion on
https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922275844 this
seems to be enough to make
```
nix-build -A pkgsMusl.haskell.packages.integer-simple.ghc884.hello
```
work again.

This is likely not the right patch (maybe `gmp` should be
`nativeBuildInput`? Or a propagated build input from the boot ghc?), but
this way I we can discuss (and I can pull the patch into my project...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138429
base-commit: 772c3e6ec590d32741e0f3d3c6d5930d194723b5

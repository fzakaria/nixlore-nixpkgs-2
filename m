From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.*: overlay provided via `overrides` does not apply to buildHaskellPackages
Date: Sun, 04 Jun 2023 20:05:34 +0000
Message-ID: <235960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235960
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g.

```
> nix-instantiate --eval --strict -E '((import ./. {}).haskellPackages.override { overrides = _: _: { __lol = true; }; }).buildHaskellPackages.__lol'
error: attribute '__lol' missing, at (string):1:1
(use '--show-trace' to show detailed location information)
```

Makes adding build tools to the package set via an overlay difficult.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235960

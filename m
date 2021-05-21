From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-updates: operation requires -fexternal-interpreter
Date: Fri, 21 May 2021 05:07:48 +0000
Message-ID: <123860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123860
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```sh
LC_ALL=C NIX_PATH=channel:nixos-unstable nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.aarch64-multiplatform-musl' -A pkgsStatic.hledger
```
states
>ghc: this operation requires -fexternal-interpreter
builder for '/nix/store/msf6r71xvk51ffhznif8f7mqlxk4my5n-shakespeare-2.0.25-aarch64-unknown-linux-musl.drv' failed with exit code 1
cannot build derivation '/nix/store/zhsad8aapkrrvi7jiwn1wr6qbk0wxzmq-hledger-1.19.1-aarch64-unknown-linux-musl.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zhsad8aapkrrvi7jiwn1wr6qbk0wxzmq-hledger-1.19.1-aarch64-unknown-linux-musl.drv' failed

**To Reproduce**
Steps to reproduce the behavior:
1. `LC_ALL=C NIX_PATH=channel:nixos-unstable nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.aarch64-multiplatform-musl' -A pkgsStatic.hledger`

**Expected behavior**
The static `hledger` binary should be build

**Additional context**
On the nixos-20.09 channel I also have this same error so I presumed just unstable for packages version would be ok in terms of issue reproducibilty ?

EDIT: Also just saw [this](https://discourse.nixos.org/t/call-to-action-for-updating-haskell-packages-after-bump-to-lts-15/6071) and as there is no drafting function for issues I close this right after creation to reopen accordingly when reproducing the error on [haskell-updates](/NixOS/nixpkgs/tree/haskell-updates)

**Notify maintainers**

@sternenseemann

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.13-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123860

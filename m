From: "rishflab" <rishflab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: Force package names to include the version number
Date: Thu, 07 Jul 2022 02:46:18 +0000
Message-ID: <180421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180421
X-GitHub-Login: rishflab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DISCLAIMER: I am nix noob so this issue may be born from a fundamental misunderstanding of Nix.

## Issue description

Nix package names do not include version numbers. This does not reflect reality.

For example; here is the [go-ethereum package.](https://search.nixos.org/packages?channel=22.05&show=go-ethereum&from=0&size=50&sort=relevance&type=packages&query=go-ethereum)

It is actually `go-ethereum-1.10.18`.

It was updated 22 days ago from 1.10.17 -> 1.10.18
https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/blockchains/go-ethereum/default.nix#L57

How would i lock to `1.10.17` in my `shell.nix`?
```
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
mkShell {
  buildInputs = [
    pkgconfig
    go-ethereum
    go_1_18
  ];
}

```
## Potential Solution

Force packages to include the version number.

Some packages already do this to some degree:
https://search.nixos.org/packages?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=python

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180421

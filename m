From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: buildPlatform/hostPlatform docs mention non-existent "platform" attribute
Date: Tue, 03 Oct 2023 02:49:11 +0000
Message-ID: <258703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258703
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The nixpkgs manual (https://nixos.org/manual/nixpkgs/stable/) has the section "Platform parameters" which describes `stdenv.buildPlatform`, `stdenv.hostPlatform` and `stdenv.targetPlatform`. Towards the end, this section mentions the `platform` attribute that is supposed to exist within these `...Platform` attribute sets. However, this doesn't seem to be the case:
```shell
nix-instantiate --eval --expr 'let pkgs=(import <nixpkgs>) {}; in pkgs.stdenv.hostPlatform.platform'
error: attribute 'platform' missing, at (string):1:36
(use '--show-trace' to show detailed location information)
```
This attribute did exist in NixOS 20.09, but it disappeared since NixOS 21.05.

## Proposal

Correct the documentation.

I don't know enough about all this `...Platform` stuff to propose specific corrections.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258703

From: "rene-tobner" <rene-tobner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Sun, 08 May 2022 13:43:06 +0000
Message-ID: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061
X-GitHub-Login: rene-tobner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked

### Steps To Reproduce
default.nix:
``` nix
with import <nixpkgs> {};
# same with:
#let
#  pkgs = import <nixpkgs> {};
#  inherit (pkgs) lib stdenv fetchFromGithub pkg-config xorg;
#in

{ lib, stdenv, fetchFromGitHub, pkg-config, xorg }:

[...]
```
1. Just using `nix-shell` on the above: lib's value non-existant

### Expected behavior
Expected bahavior was seen with:
``` sh
nix-shell -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
-> lib and the other references have their value and nix-shell is available!

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-17-amd64, Debian GNU/Linux, 10 (buster), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(rtb): `"nixpkgs"`
 - nixpkgs: `/home/rtb/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172061

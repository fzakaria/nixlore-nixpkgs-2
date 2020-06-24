From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq: fails to cross-compile
Date: Wed, 24 Jun 2020 16:10:11 +0000
Message-ID: <91418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91418
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`dnsmasq` fails to cross-compile on atleast `armv7l` and `aarch64`.

it fails with:
```
dbus.c:21:10: fatal error: dbus/dbus.h: No such file or directory
   21 | #include <dbus/dbus.h>
      |          ^~~~~~~~~~~~~
```
**To Reproduce**
Steps to reproduce the behavior:
- `nix-build https://github.com/NixOS/nixpkgs/archive/d8d19f249793966d1cce391d54203cc717764e63.tar.gz -A pkgsCross.armv7l-hf-multiplatform.dnsmasq`
- `nix-build https://github.com/NixOS/nixpkgs/archive/d8d19f249793966d1cce391d54203cc717764e63.tar.gz -A pkgsCross.aarch64-multiplatform.dnsmasq`

**Expected behavior**
dnsmasq is successfully cross-compiled.

**Notify maintainers**
@edolstra @fpletz @globin

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2, NixOS, 20.09pre229870.22c98819ccd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229870.22c98819ccd, nixos-20.03-20.03.2176.a84b797b28e"`
 - channels(betaboon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91418

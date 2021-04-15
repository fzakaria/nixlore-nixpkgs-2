From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutls does not build with pkgsMusl
Date: Thu, 15 Apr 2021 20:44:52 +0000
Message-ID: <119568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119568
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pkgsMusl.gnutls does not build because of:
```
builder for '/nix/store/7vl3jy07n6ja5pqmizwi8l5f1mq60pzr-gnutls-3.7.1.drv' failed with exit code 2; last 8 log lines:
  unpacking sources
  unpacking source archive /nix/store/hqidn52zl5c9b2mvac87gr1c5n1vykpg-gnutls-3.7.1.tar.xz
  source root is gnutls-3.7.1
  setting SOURCE_DATE_EPOCH to timestamp 1615377559 of file gnutls-3.7.1/doc/gnutls.info
  patching sources
  applying patch /nix/store/51zw3ipvxllxyk0h9gy0a3v7g6h6488h-nix-ssl-cert-file.patch
  patching file lib/system/certs.c
  sed: can't read tests/cert-tests/certtool: No such file or directory
[0 built (1 failed)]
error: build of '/nix/store/7vl3jy07n6ja5pqmizwi8l5f1mq60pzr-gnutls-3.7.1.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix repl`
2. `:l https://github.com/NixOS/nixpkgs/archive/30b6835d6d643d2b5dfec7eb6168a4c894af413a.tar.gz`
2. `:b pkgsMusl.gnutls`

**Expected behavior**
The library is built

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@fpletz @edolstra

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3777.ad7604ddbd9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(kpg): `""`
 - channels(root): `"nixos-20.09.3777.ad7604ddbd9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119568

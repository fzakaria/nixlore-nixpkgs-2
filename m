From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openldap: fails to cross-compile
Date: Wed, 24 Jun 2020 13:37:09 +0000
Message-ID: <91407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91407
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`openldap` fails to cross-compile for (at least) `aarch64` and `armv7l`.

**To Reproduce**
- `nix-build https://github.com/NixOS/nixpkgs/archive/d8d19f249793966d1cce391d54203cc717764e63.tar.gz -A pkgsCross.aarch64-multiplatform.openldap`
- `nix-build https://github.com/NixOS/nixpkgs/archive/d8d19f249793966d1cce391d54203cc717764e63.tar.gz -A pkgsCross.armv7l-hf-multiplatform.openldap`

**Expected behavior**
Build succeeds

**Additional context**
- fails with `../../../../libtool: line 1322: gcc: command not found`
- possible root cause: https://git.openldap.org/openldap/openldap/-/blob/master/contrib/slapd-modules/passwd/sha2/Makefile#L11

**Notify maintainers**
cc @lovek323

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.2, NixOS, 20.09pre229870.22c98819ccd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre229870.22c98819ccd, nixos-20.03-20.03.2176.a84b797b28e"`
 - channels(betaboon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91407

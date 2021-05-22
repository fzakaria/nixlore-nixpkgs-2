From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave.withPackages (ps: []) fails on empty list
Date: Sat, 22 May 2021 04:08:21 +0000
Message-ID: <123964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123964
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The new `octave.withPackages` functionality looks super cool (thanks @KarlJoad @doronbehar!). I just notices that it seems to error on an empty list.

**To Reproduce**
On latest master run `nix-build -E 'with import <nixpkgs> {}; octave.withPackages (ps: [])'`. Output is:
```
these derivations will be built:
  /nix/store/600i5phg52q4h1cag42l1ii8k2fa262h-octave-6.2.0-env.drv
building '/nix/store/600i5phg52q4h1cag42l1ii8k2fa262h-octave-6.2.0-env.drv'...
created 5 symlinks in user environment
rm: missing operand
Try 'rm --help' for more information.
builder for '/nix/store/600i5phg52q4h1cag42l1ii8k2fa262h-octave-6.2.0-env.drv' failed with exit code 1
```
**Expected behavior**
Successful build of Octave with no packages installed.

**Additional context**
On the other hand, `nix-build -E 'with import <nixpkgs> {}; octave.withPackages (ps: [ps.arduino])'` works fine, so this is just a small edge case.

**Notify maintainers**
@raskin @doronbehar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-051100-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"codedown, nixpkgs-20.09.3072.d4c29df154d, nixpkgs-unstable-21.03pre269202.66e66b9d481"`
 - channels(tom): `"nixpkgs-20.09.4159.a7064e23973, nixpkgs-unstable-21.05pre290943.80fcac0b311"`
 - nixpkgs: `/home/tom/tools/nixpkgs`
```
Maintainer information:
```yaml
attribute: [octave]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123964

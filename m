From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LLVM 11 failing dependent-libraries.test on armv7
Date: Sat, 06 Mar 2021 13:24:07 +0000
Message-ID: <115252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115252
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`llvm_11` fails to build on armv7. It compiles, but then fails one test, making the derivation fail.

**To Reproduce**
`nix-build '<nixpkgs/nixos>' -A pkgs.llvm_11` on armv7.

**Expected behavior**
The build completes successfully, passing all tests (except for tests known to be broken).

**Screenshots**

**Additional context**
I'm currently trying this on b5702fd5665, but with b3640e024f01453b3c4f720135dc6cff529da8ab reverted because of #107386. I'm using '<nixpkgs/nixos>' since I have a few options set to minimize build times and I'd prefer not bootstrapping from gcc/binutils/etc just to see llvm fail later, but if you insist I can try building it with a clean config.

[Build output](https://gist.github.com/Patagonicus/d5a1f87dbda64de0d782a23ad855c2be)

**Notify maintainers**

@lovek323 @7c6f434c @dtzWill @primeos

**Metadata**
```
 - system: `"armv7l-linux"`
 - host os: `Linux 4.14.180, NixOS, 21.03.git.cb78e6104df (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `""`
 - nixpkgs: `/home/philipp/nixpkgs`
```
Note that that is showing the nixpkgs version for my currently running system. I'm trying to build it for a newer version of nixpkgs, listed above. llvm_11 failing is currently blocking me from upgrading since I need borgbackup and it has a transitive dependency on llvm_11 now (through the Python cryptography module and rust).

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: llvm_11
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115252

From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MEGAsync - Segmentation fault
Date: Tue, 09 Feb 2021 19:49:13 +0000
Message-ID: <112572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112572
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Latest MEGAsync app fails to start (Segmentation fault), probably because of `crypto++`.
Not sure if it is NixOS related or just a MEGAsync bug.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `megasync`
2. Run it
3. Segmentation fault

**Expected behavior**
No crash

**Additional context**
Crash dump:
```
MEGAprivate ERROR DUMP
Application: MEGAsync [64 bit]
Version code: 4305.0
Module name: megasync
Timestamp: 1612899382036
Operating system: Linux
System version:  nixos 21.03pre26/#1-NixOS SMP Wed Feb 3 22:26:02 UTC 2021
System release:  5.4.95
System arch: x86_64
Error info:
Segmentation fault (11) at address 0x20
Stacktrace:
/nix/store/nf9vk0s2w5w9xqw70jdzizbnq8bipr7c-crypto++-8.4.0/lib/libcryptopp.so.8(_ZN8CryptoPP16IteratedHashBaseIjNS_18HashTransformationEE14TruncatedFinalEPhm+0x1c0) [0x7f6011353990]
/nix/store/nf9vk0s2w5w9xqw70jdzizbnq8bipr7c-crypto++-8.4.0/lib/libcryptopp.so.8(_ZN8CryptoPP16IteratedHashBaseIjNS_18HashTransformationEE14TruncatedFinalEPhm+0x1c0) [0x7f6011353990]
/nix/store/nf9vk0s2w5w9xqw70jdzizbnq8bipr7c-crypto++-8.4.0/lib/libcryptopp.so.8(_ZN8CryptoPP10RandomPool18IncorporateEntropyEPKhm+0xda) [0x7f60113a0d7a]
/nix/store/nf9vk0s2w5w9xqw70jdzizbnq8bipr7c-crypto++-8.4.0/lib/libcryptopp.so.8(_ZN8CryptoPP20AutoSeededRandomPool6ReseedEbj+0x43) [0x7f6011387323]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x5d7801]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x6cfa37]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x6d03bb]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x669d4f]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x7b8265]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x4948df]
/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libc.so.6(__libc_start_main+0xed) [0x7f600f0e7ded]
/nix/store/hklsbsd9xyh42x143r7j0ldb2d3bhrbb-megasync-4.3.5.0/bin/megasync() [0x49663a]
```
**Notify maintainers**

@michojel

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.95, NixOS, 21.03pre268835.8c8731330b5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(mateusz): `"home-manager, nixpkgs-21.03pre268835.8c8731330b5"`
 - channels(root): `"home-manager, nixos-21.03pre268835.8c8731330b5, nixos-hardware, nixpkgs-21.03pre268835.8c8731330b5"`
 - nixpkgs: `/home/mateusz/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112572

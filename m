From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia legacy 390 build failure with Linux 5.10
Date: Tue, 27 Apr 2021 12:17:51 +0000
Message-ID: <120856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120856
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Build fails with
```
build/kernel/common/inc/nv-linux.h:164:10: fatal error: linux/ioctl32.h: No such file or directory
  164 | #include <linux/ioctl32.h>          /* register_ioctl32_conversion()    */
      |          ^~~~~~~~~~~~~~~~~
```
**To Reproduce**
Steps to reproduce the behavior:
1. build https://gist.github.com/lourkeur/e0a3df6e742d8e105c27ccbc187cf86b

**Expected behavior**
build should succeed.

**Screenshots**

**Additional context**
updating the nvidia package should fix this as [release notes from last week](https://www.nvidia.co.uk/Download/driverResults.aspx/173291/en-uk) state:
>Fixed a driver installation failure on Linux kernel 5.11 release candidates, where the NVIDIA kernel module failed to build with error "fatal error: asm/kmap_types.h: No such file or directory".
PR on the way

**Notify maintainers**
@baracoder

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.187, NixOS, 21.05.20210425.1fe6ed3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `""`
 - channels(louis): `""`
 - nixpkgs: `/nix/store/fkjfrpn7yhjwaqrqfp8ifwgfiixc2lxg-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120856

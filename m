From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update GRUB to address recent CVE-2020-10713 BootHole security vulnerability (and more) - 29 Jul 2020
Date: Thu, 30 Jul 2020 11:12:41 +0000
Message-ID: <94224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94224
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

https://www.debian.org/security/2020/dsa-4735

Several vulnerabilities have been discovered in the GRUB2 bootloader.

-    CVE-2020-10713 A flaw in the grub.cfg parsing code was found allowing to break UEFI Secure Boot and load arbitrary code. Details can be found at https://www.eclypsium.com/2020/07/29/theres-a-hole-in-the-boot/
-    CVE-2020-14308 It was discovered that grub_malloc does not validate the allocation size allowing for arithmetic overflow and subsequently a heap-based buffer overflow.
-    CVE-2020-14309 An integer overflow in grub_squash_read_symlink may lead to a heap based buffer overflow.
-    CVE-2020-14310 An integer overflow in read_section_from_string may lead to a heap based buffer overflow.
-    CVE-2020-14311 An integer overflow in grub_ext2_read_link may lead to a heap-based buffer overflow.
-    CVE-2020-15706  script: Avoid a use-after-free when redefining a function during execution.
-    CVE-2020-15707 An integer overflow flaw was found in the initrd size handling.

**To Reproduce**

N/A

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**

No maintainers listed in `grub2.meta`

Cc @grahamc of NixOS security team

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50-hardened, NixOS, 20.03.2425.9a3e34ae601 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2611.bb8f0cc2279"`
 - channels(user): `"unstable-20.09pre235212.a5cc7d31977"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: [ grub2 ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94224

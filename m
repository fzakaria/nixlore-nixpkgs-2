From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xen does not build on EFI systems, deprecated checks being performed
Date: Fri, 18 Jun 2021 20:00:58 +0000
Message-ID: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Xen package does not build on EFI systems even while support was added in **#60485 Add support for booting as Xen dom0 on EFI systems.**

**To Reproduce**
Enable Xen in `configuration.nix` on a system with EFI boot:
```
virtualisation.xen.enable = true;
```
**Expected behavior**
Xen packages are built and enabled.

**Log**
Error message is given to the user as nix configuration fails to build.
```
error:
Failed assertions:
 - Xen currently does not support EFI boot
```
Related to #12225, failed assertion.

**Notify maintainers**

Xen maintainers @eelco @tstrobel @oxij

**Metadata**
Using `nixos 21.05` with EFI boot

Maintainer information:

https://github.com/NixOS/nixpkgs/blob/78af98a068906cb88fa14c31bd703341562bf890/nixos/modules/virtualisation/xen-dom0.nix#L150-L157

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127404

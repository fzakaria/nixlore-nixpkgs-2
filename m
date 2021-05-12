From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RX 6700 XT not supported by amdgpu driver
Date: Wed, 12 May 2021 21:34:38 +0000
Message-ID: <122776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122776
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When upgrading to my new gpu, I wouldn't be able to get any driver working. No matter which driver I chose, I get the same error (see below) and the TTY freezes. I can still log in with ssh. And if I rollback to the current linux version, amdgpu fails to load and thereby fail to crash as well. However, since no driver detected the card, nothing works anyway.

**To Reproduce**
1. Buy an RX 6700 XT (good luck)
2. Use any of the mesa, amdgpu or ati video drivers
3. Use linuxPackages_latest
4. rebuild and restart

**Expected behavior**
It should preferrably just work

**Screenshots**
No screenshot, but relevant snippet from dmesg:
```
[    2.768311] amdgpu 0000:0b:00.0: Direct firmware load for amdgpu/navy_flounder_sos.bin failed with error -2
[    2.768314] amdgpu 0000:0b:00.0: amdgpu: failed to init sos firmware
[    2.768319] [drm:psp_sw_init [amdgpu]] *ERROR* Failed to load psp firmware!
[    2.768494] [drm:amdgpu_device_init.cold [amdgpu]] *ERROR* sw_init of IP block <psp> failed -2
[    2.768690] amdgpu 0000:0b:00.0: amdgpu: amdgpu_device_ip_init failed
[    2.768698] amdgpu 0000:0b:00.0: amdgpu: Fatal error during GPU init
[    2.768730] amdgpu: probe of 0000:0b:00.0 failed with error -2
```
**Additional context**
I have found [this archwiki post](https://bbs.archlinux.org/viewtopic.php?id=241528) highlighting the same issue but with a different graphics card.
It seems that the file `amdgpu/navy_flounder_sos.bin` should be included in the initramfs, if I understand correctly.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.19, NixOS, 21.05.20210511.ca26ea5 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"home-manager, nixos-21.05pre286880.7cb76200088, nixos-hardware"`
 - channels(simon): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I'm using flakes, btw.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122776

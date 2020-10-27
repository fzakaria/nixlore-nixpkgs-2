From: "wjjunyor-zz" <wjjunyor-zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox Fails to Buils
Date: Tue, 27 Oct 2020 06:18:56 +0000
Message-ID: <101823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101823
X-GitHub-Login: wjjunyor-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**While building VirtualBox with Extension Pack **
I am trying to add VirtualBox via configuration.nix, but while the switch, the nixos-build returns the following error:
```In file included from /build/virtualbox-6.1.14-modsrc/vboxdrv/linux/SUPDrv-linux.c:33:
/build/virtualbox-6.1.14-modsrc/vboxdrv/r0drv/linux/the-linux-kernel.h:141:11: fatal error: linux/smp_lock.h: No such file or directory
  141 | # include <linux/smp_lock.h>
      |           ^~~~~~~~~~~~~~~~~~
```
**To Reproduce**
Steps to reproduce the behavior:
1. On NixOs 21.03pre248308.5d0e2d55
2. add the following to your configuration.nix:
```
  # Virtualization activation fos this user
   virtualisation.virtualbox.host.enable = true;
   virtualisation.virtualbox.host.enableExtensionPack = true;
   users.extraGroups.vboxusers.members = [ "youruser" ];
```3. Run: `sudo nixos-rebuild switch --upgrade`

**Expected behavior**
Instead of a complete successful rebuild, the nixos-rebuild command returns: `error: build of '/nix/store/xaalq56p55l35dacjbwhqigvlf50c3q7-nixos-system-T101-21.03pre248308.5d0e2d55.drv' failed`

**Notify maintainers**
Please @svanderburg are you aware? Is this an issue?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result. **No results**.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101823

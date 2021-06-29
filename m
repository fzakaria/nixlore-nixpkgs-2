From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia driver causing boot to hang with networking error
Date: Tue, 29 Jun 2021 05:31:17 +0000
Message-ID: <128591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128591
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Installing Nvidia driver causes weird networking bug on reboot, and hangs the boot process, preventing Gnome login screen from loading.  Booting hangs at this error:
````
Starting WPA supplicant...
[ OK ] Started WPA supplicant.
[30.007919] ieee80211 phy0: brcmf_inetaddr_changed: fail to get arp ip table err:-52
````

Removing Nvidia driver from configuration.nix, rebuilding, and rebooting fixes the problem.

**To Reproduce**
Steps to reproduce the behavior:

1. Add `services.xserver.videoDrivers = [ "nvidia" ];` to configuration.nix
2. run `nixos-rebuild boot`
3. reboot.  error occurs during boot.

(`nixos-rebuild switch` can complete without error, but shortly after the system will hang due to this bug.  rebooting into the prior working generation is required).

Removing `services.xserver.videoDrivers = [ "nvidia" ];` from configuration.nix, rebuilding and rebooting fixes the problem.

**Expected behavior**
Re/booting should succeed without error and load Gnome login screen.

**Screenshots**

**Additional context**

Xeon system with dual GeForce 1070 GPUs.

[configuration.nix of broken config](https://gist.github.com/byrongibson/2d7b969cd774462f66fe516428a66435).

[working hardware-configuration.nix](https://gist.github.com/byrongibson/c0c27c49bc335b481d3dded86fd24d10)

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
````
$> nix-shell -p nix-info --run "nix-info -m"                                     
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev
copying path '/nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.43, NixOS, 21.05.993.93963c27b93 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:  Possibly:
nixos/modules/hardware/video/nvidia.nix
nixos/modules/services/x11/xserver.nix
nixos/modules/system/boot/kernel.nix
pkgs/os-specific/linux/nvidia-x11/builder.sh

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128591

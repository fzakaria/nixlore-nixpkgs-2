From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drm/amdgpu crashes on suspend in none+xmonad session
Date: Mon, 11 Jan 2021 20:25:32 +0000
Message-ID: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
For past week or so my system consistently crashes when when being suspended to RAM. The problem exists only when I'm logged in to xmonad+none session and logs seems to point to drm & amdgpu.

kernels tested:

- 5.4 kernel
- 5.9 kernel
- 5.10 kenel

Behavior is consistent across kernel versions.

**To Reproduce**
Steps to reproduce the behavior:
1. Log into none+xmonad session (windows manager set to xmonad)
2. run suspend `systemctl suspend`
3. system freezes

This works fine though:
1. Log into plasma5 session
2. click "Sleep" or run `systemctl suspend`
3. suspending to ram works as expected.

**Expected behavior**
Suspend should not crash in either case. I'm puzzled by the fact that this works fine with plasma though I observe [different reggresion in plasma recently as well](https://github.com/NixOS/nixpkgs/issues/108941)

**Additional context**
These are the logs from crashes:

**Logs**
```
Jan 11 14:27:14 nixos-mainframe kernel: [drm:dce112_get_pix_clk_dividers [amdgpu]] *ERROR* dce112_get_pix_clk_dividers: Invalid parameters!!
Jan 11 14:27:14 nixos-mainframe kernel: [drm:dm_restore_drm_connector_state [amdgpu]] *ERROR* Restoring old state failed with -22
```
```
Jan 11 01:45:28 nixos-mainframe systemd[1]: Starting Suspend...
Jan 11 01:45:28 nixos-mainframe systemd-sleep[3095]: Suspending system...
Jan 11 01:45:28 nixos-mainframe kernel: PM: suspend entry (deep)
Jan 11 01:45:31 nixos-mainframe kernel: Filesystems sync: 0.005 seconds
Jan 11 01:45:31 nixos-mainframe kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
Jan 11 01:45:31 nixos-mainframe kernel: OOM killer disabled.
Jan 11 01:45:31 nixos-mainframe kernel: Freezing remaining freezable tasks ... (elapsed 0.000 seconds) done.
Jan 11 01:45:31 nixos-mainframe kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Jan 11 01:45:31 nixos-mainframe kernel: sd 2:0:0:0: [sda] Synchronizing SCSI cache
Jan 11 01:45:31 nixos-mainframe kernel: sd 2:0:0:0: [sda] Stopping disk
Jan 11 01:45:31 nixos-mainframe kernel: PM: pci_pm_suspend(): hcd_pci_suspend+0x0/0x30 [usbcore] returns -16
Jan 11 01:45:31 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_suspend+0x0/0x130 returns -16
Jan 11 01:45:31 nixos-mainframe kernel: PM: Device 0000:0c:00.3 failed to suspend async: error -16
Jan 11 01:45:31 nixos-mainframe kernel: [drm] ring test on 10 succeeded in 12 usecs
Jan 11 01:45:31 nixos-mainframe kernel: [drm] ring test on 10 succeeded in 29 usecs
Jan 11 01:45:31 nixos-mainframe kernel: PM: Some devices failed to suspend, or early wake event detected
Jan 11 01:45:31 nixos-mainframe kernel: sd 2:0:0:0: [sda] Starting disk
Jan 11 01:45:31 nixos-mainframe kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000300000).
Jan 11 01:45:31 nixos-mainframe kernel: [drm] PSP is resuming...
Jan 11 01:45:31 nixos-mainframe kernel: amdgpu 0000:0b:00.0: sos fw version = 0x100250.
Jan 11 01:45:31 nixos-mainframe kernel: amdgpu 0000:0b:00.0: sos fw version = 0x100250.
Jan 11 01:45:31 nixos-mainframe kernel: [drm] reserve 0x900000 from 0x81fe400000 for PSP TMR
Jan 11 01:45:31 nixos-mainframe kernel: amdgpu: [powerplay] SMU is resuming...
Jan 11 01:45:31 nixos-mainframe kernel: nvme nvme0: 7/0/0 default/read/poll queues
Jan 11 01:45:31 nixos-mainframe kernel: nvme nvme1: 7/0/0 default/read/poll queues
Jan 11 01:45:31 nixos-mainframe kernel: ata4: SATA link down (SStatus 0 SControl 300)
Jan 11 01:45:31 nixos-mainframe kernel: ata1: SATA link down (SStatus 0 SControl 300)
Jan 11 01:45:31 nixos-mainframe kernel: amdgpu: [powerplay] failed send message: EnableAllSmuFeatures (6) response 0xffffffc2
Jan 11 01:45:31 nixos-mainframe kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <smu> failed -62
Jan 11 01:45:31 nixos-mainframe kernel: [drm:amdgpu_device_resume [amdgpu]] *ERROR* amdgpu_device_ip_resume failed (-62).
Jan 11 01:45:31 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
Jan 11 01:45:31 nixos-mainframe kernel: PM: Device 0000:0b:00.0 failed to resume async: error -62
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 21.03pre262347.257cbbcd3ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(marek): `"nixos-21.03pre262020.f211631c1cb"`
 - channels(root): `"nixos-21.03pre262347.257cbbcd3ab, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  services.xserver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109048

From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drm/amdgpu crashes on suspend in none+xmonad session
Date: Sat, 23 Jan 2021 11:46:32 +0000
Message-ID: <109048.c765910937@nixpkgs.nixlore.dev>
In-Reply-To: <109048@nixpkgs.nixlore.dev>
References: <109048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109048#issuecomment-765910937
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so **kenel 5.10 does not fix the problem**. I was just lucky or something when I tried it before. I still get the same type of crash even with 5.10
```
Jan 23 12:42:24 nixos-mainframe systemd[1]: Starting Suspend...
Jan 23 12:42:24 nixos-mainframe systemd-sleep[2847]: Suspending system...
Jan 23 12:42:24 nixos-mainframe kernel: PM: suspend entry (deep)
Jan 23 12:42:24 nixos-mainframe kernel: Filesystems sync: 0.008 seconds
Jan 23 12:42:27 nixos-mainframe kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
Jan 23 12:42:27 nixos-mainframe kernel: OOM killer disabled.
Jan 23 12:42:27 nixos-mainframe kernel: Freezing remaining freezable tasks ... (elapsed 0.000 seconds) done.
Jan 23 12:42:27 nixos-mainframe kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Jan 23 12:42:27 nixos-mainframe kernel: sd 2:0:0:0: [sda] Synchronizing SCSI cache
Jan 23 12:42:27 nixos-mainframe kernel: sd 2:0:0:0: [sda] Stopping disk
Jan 23 12:42:27 nixos-mainframe kernel: PM: pci_pm_suspend(): hcd_pci_suspend+0x0/0x30 [usbcore] returns -16
Jan 23 12:42:27 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_suspend+0x0/0x160 returns -16
Jan 23 12:42:27 nixos-mainframe kernel: PM: Device 0000:0c:00.3 failed to suspend async: error -16
Jan 23 12:42:27 nixos-mainframe kernel: [drm] free PSP TMR buffer
Jan 23 12:42:27 nixos-mainframe kernel: PM: Some devices failed to suspend, or early wake event detected
Jan 23 12:42:27 nixos-mainframe kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000000000).
Jan 23 12:42:27 nixos-mainframe kernel: sd 2:0:0:0: [sda] Starting disk
Jan 23 12:42:27 nixos-mainframe kernel: [drm] PSP is resuming...
Jan 23 12:42:27 nixos-mainframe kernel: nvme nvme0: 7/0/0 default/read/poll queues
Jan 23 12:42:27 nixos-mainframe kernel: [drm] reserve 0x900000 from 0x800f400000 for PSP TMR
Jan 23 12:42:27 nixos-mainframe kernel: nvme nvme1: 7/0/0 default/read/poll queues
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: RAS: optional ras ta ucode is not available
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: RAP: optional rap ta ucode is not available
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: SMU is resuming...
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: smu driver if version = 0x00000036, smu fw if version = 0x00000037, smu fw version = 0x002a3d00 (42.61.0)
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: SMU driver if version not matched
Jan 23 12:42:27 nixos-mainframe kernel: ata4: SATA link down (SStatus 0 SControl 300)
Jan 23 12:42:27 nixos-mainframe kernel: ata1: SATA link down (SStatus 0 SControl 300)
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: failed send message:     RunBtc (58)         param: 0x00000000 response 0xffffffc2
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: RunBtc failed!
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: Failed to setup smc hw!
Jan 23 12:42:27 nixos-mainframe kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <smu> failed -62
Jan 23 12:42:27 nixos-mainframe kernel: amdgpu 0000:0b:00.0: amdgpu: amdgpu_device_ip_resume failed (-62).
Jan 23 12:42:27 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
Jan 23 12:42:27 nixos-mainframe kernel: PM: Device 0000:0b:00.0 failed to resume async: error -62
Jan 23 12:42:27 nixos-mainframe kernel: OOM killer enabled.
Jan 23 12:42:27 nixos-mainframe kernel: Restarting tasks ... done.
Jan 23 12:42:27 nixos-mainframe xserver-wrapper[1113]: (WW) AMDGPU(0): flip queue failed: Device or resource busy
Jan 23 12:42:27 nixos-mainframe xserver-wrapper[1113]: (WW) AMDGPU(0): Page flip failed: Device or resource busy
Jan 23 12:42:27 nixos-mainframe xserver-wrapper[1113]: (EE) AMDGPU(0): present flip failed
Jan 23 12:42:27 nixos-mainframe kernel: PM: suspend exit
Jan 23 12:42:27 nixos-mainframe kernel: PM: suspend entry (s2idle)
```

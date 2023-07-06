From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot fastcharge more than one Apple device at the same time
Date: Thu, 06 Jul 2023 22:12:56 +0000
Message-ID: <241978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241978
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`apple-mfi-fastcharge` is used to negotiate charging speeds fast than 500mA with Apple devices and works as expected for a single device. Plugging in more than one device leads to this kernel trace:
```
Jul 06 23:51:43 xxx kernel: sysfs: cannot create duplicate filename '/class/power_supply/apple_mfi_fastcharge'
Jul 06 23:51:43 xxx kernel: CPU: 10 PID: 84351 Comm: kworker/10:0 Tainted: P           O       6.3.10 #1-NixOS
Jul 06 23:51:43 xxx kernel: Hardware name: LENOVO 20XHCTO1WW/20XHCTO1WW, BIOS R1NET56W (1.26) 02/21/2023
Jul 06 23:51:43 xxx kernel: Workqueue: usb_hub_wq hub_event [usbcore]
Jul 06 23:51:43 xxx kernel: Call Trace:
Jul 06 23:51:43 xxx kernel:  <TASK>
Jul 06 23:51:43 xxx kernel:  dump_stack_lvl+0x47/0x60
Jul 06 23:51:43 xxx kernel:  sysfs_warn_dup+0x5a/0x70
Jul 06 23:51:43 xxx kernel:  sysfs_do_create_link_sd+0xcf/0xe0
Jul 06 23:51:43 xxx kernel:  device_add+0x298/0x8a0
Jul 06 23:51:43 xxx kernel:  __power_supply_register+0x24f/0x400
Jul 06 23:51:43 xxx kernel:  mfi_fc_probe+0x94/0x110 [apple_mfi_fastcharge]
Jul 06 23:51:43 xxx kernel:  ? down_read+0x12/0xa0
Jul 06 23:51:43 xxx kernel:  usb_probe_device+0x3d/0x110 [usbcore]
Jul 06 23:51:43 xxx kernel:  really_probe+0x1a2/0x400
Jul 06 23:51:43 xxx kernel:  ? __pfx___device_attach_driver+0x10/0x10
Jul 06 23:51:43 xxx kernel:  __driver_probe_device+0x78/0x160
Jul 06 23:51:43 xxx kernel:  driver_probe_device+0x1f/0x90
Jul 06 23:51:43 xxx kernel:  __device_attach_driver+0x89/0x110
Jul 06 23:51:43 xxx kernel:  bus_for_each_drv+0x95/0xf0
Jul 06 23:51:43 xxx kernel:  __device_attach+0xb2/0x1b0
Jul 06 23:51:43 xxx kernel:  bus_probe_device+0x8d/0xa0
Jul 06 23:51:43 xxx kernel:  device_add+0x681/0x8a0
Jul 06 23:51:43 xxx kernel:  usb_new_device+0x403/0x4e0 [usbcore]
Jul 06 23:51:43 xxx kernel:  hub_event+0x12ce/0x1c60 [usbcore]
Jul 06 23:51:43 xxx kernel:  ? __pm_runtime_suspend+0x4a/0xd0
Jul 06 23:51:43 xxx kernel:  process_one_work+0x1c8/0x3c0
Jul 06 23:51:43 xxx kernel:  worker_thread+0x51/0x390
Jul 06 23:51:43 xxx kernel:  ? __pfx_worker_thread+0x10/0x10
Jul 06 23:51:43 xxx kernel:  kthread+0xde/0x110
Jul 06 23:51:43 xxx kernel:  ? __pfx_kthread+0x10/0x10
Jul 06 23:51:43 xxx kernel:  ret_from_fork+0x2c/0x50
Jul 06 23:51:43 xxx kernel:  </TASK>
Jul 06 23:51:43 xxx kernel: apple-mfi-fastcharge 3-2: Can't register battery
Jul 06 23:51:43 xxx kernel: apple-mfi-fastcharge: probe of 3-2 failed with error -17
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Plug in an Apple device via USB
2. Plug in a second Apple device via USB

### Expected behavior
More than one device can be fast charged at the same time.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.10, NixOS, 23.11 (Tapir), 23.11.20230701.645ff62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(user): `"home-manager-23.05.tar.gz"`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241978

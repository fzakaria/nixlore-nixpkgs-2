From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: v4l2loopback: incompatible with kernel 6.2.10 (boot hangs)
Date: Wed, 12 Apr 2023 07:34:38 +0000
Message-ID: <225855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225855
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After my last update I wasn't able to boot, got a trace & hang on the boot screen.
Hardware is Dell XPS 13 9310.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade to 6.2.10 (latest on unstable)
2. Reboot to that profile
3. ⛈

### Additional context

Here is the part of journalctl about this:
```
Apr 12 09:06:47 innodellix systemd-modules-load[731]: Inserted module 'cpufreq_powersave'
Apr 12 09:06:47 innodellix systemd[1]: Starting Reload zram kernel module when number of devices changes...
Apr 12 09:06:47 innodellix lvm[773]: PV /dev/dm-0 online, VG vg0 is complete.
Apr 12 09:06:47 innodellix lvm[773]: VG vg0 finished
Apr 12 09:06:47 innodellix systemd-modules-load[731]: Inserted module 'loop'
Apr 12 09:06:47 innodellix kernel: loop: module loaded
Apr 12 09:06:47 innodellix kernel: BUG: kernel NULL pointer dereference, address: 0000000000000070
Apr 12 09:06:47 innodellix kernel: #PF: supervisor read access in kernel mode
Apr 12 09:06:47 innodellix kernel: #PF: error_code(0x0000) - not-present page
Apr 12 09:06:47 innodellix kernel: PGD 0 P4D 0
Apr 12 09:06:47 innodellix kernel: Oops: 0000 [#1] PREEMPT SMP NOPTI
Apr 12 09:06:47 innodellix kernel: CPU: 0 PID: 56 Comm: kworker/0:1 Tainted: G     U     O       6.2.10 #1-NixOS
Apr 12 09:06:47 innodellix kernel: Hardware name: Dell Inc. XPS 13 9310 2-in-1/0062CR, BIOS 2.13.0 08/09/2022
Apr 12 09:06:47 innodellix kernel: Workqueue: kacpi_notify acpi_os_execute_deferred
Apr 12 09:06:47 innodellix kernel: RIP: 0010:cpufreq_update_limits+0x10/0x30
Apr 12 09:06:47 innodellix kernel: Code: 0f 0b eb b1 66 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 48 8b 05 98 60 a4 01 <48> 8b 40 70 48 85 c0 74 05 ff e0 cc 66 90 e9 0d ff ff ff 66 66 2e
Apr 12 09:06:47 innodellix kernel: RSP: 0000:ffffb3e7402d3e48 EFLAGS: 00010246
Apr 12 09:06:47 innodellix kernel: RAX: 0000000000000000 RBX: ffff8fc501302000 RCX: 0000000000000000
Apr 12 09:06:47 innodellix kernel: RDX: 0000000000000000 RSI: 0000000000000292 RDI: 0000000000000000
Apr 12 09:06:47 innodellix kernel: RBP: ffff8fc501c41000 R08: 0000000000000000 R09: 0000000000000002
Apr 12 09:06:47 innodellix kernel: R10: ffffb3e7402d3dc8 R11: 0000000000000001 R12: 0000000000000000
Apr 12 09:06:47 innodellix kernel: R13: 0000000000000000 R14: ffff8fc5011730c0 R15: ffff8fc545534418
Apr 12 09:06:47 innodellix kernel: FS:  0000000000000000(0000) GS:ffff8fcc6f600000(0000) knlGS:0000000000000000
Apr 12 09:06:47 innodellix kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 12 09:06:47 innodellix kernel: CR2: 0000000000000070 CR3: 0000000147962006 CR4: 0000000000f70ef0
Apr 12 09:06:47 innodellix kernel: PKRU: 55555554
Apr 12 09:06:47 innodellix kernel: Call Trace:
Apr 12 09:06:47 innodellix kernel:  <TASK>
Apr 12 09:06:47 innodellix kernel:  acpi_processor_notify+0x62/0x120
Apr 12 09:06:47 innodellix kernel:  acpi_ev_notify_dispatch+0x46/0x70
Apr 12 09:06:47 innodellix kernel:  acpi_os_execute_deferred+0x17/0x30
Apr 12 09:06:47 innodellix kernel:  process_one_work+0x1c5/0x3c0
Apr 12 09:06:47 innodellix kernel:  worker_thread+0x51/0x390
Apr 12 09:06:47 innodellix kernel:  ? _raw_spin_lock_irqsave+0x27/0x60
Apr 12 09:06:47 innodellix kernel:  ? __pfx_worker_thread+0x10/0x10
Apr 12 09:06:47 innodellix kernel:  kthread+0xea/0x120
Apr 12 09:06:47 innodellix kernel:  ? __pfx_kthread+0x10/0x10
Apr 12 09:06:47 innodellix kernel:  ret_from_fork+0x29/0x50
Apr 12 09:06:47 innodellix kernel:  </TASK>
Apr 12 09:06:47 innodellix kernel: Modules linked in: acpi_tad pinctrl_tigerlake acpi_cpufreq(+) ac(+) zsmalloc loop cpufreq_powersave tun tap macvlan veth bridge stp llc kvm_intel kvm irqbypass v4l2loopback(O) videodev mc fuse configfs efivarfs ip_tables x_tables autofs4 dm_crypt cbc encrypted_keys trusted asn1_encoder tee tpm rng_core i915 i2c_algo_bit drm_buddy cec intel_gtt drm_display_helper drm_kms_helper syscopyarea sysfillrect sysimgblt ttm agpgart rtsx_pci_sdmmc drm nvme mmc_core nvme_core xhci_pci xhci_pci_renesas xhci_hcd t10_pi input_leds led_class atkbd crc64_rocksoft crc64 crc_t10dif rtsx_pci sha512_ssse3 crct10dif_generic libps2 sha512_generic aesni_intel crct10dif_pclmul video vivaldi_fmap usbcore libaes crypto_simd cryptd i2c_core mfd_core crct10dif_common usb_common battery i8042 wmi rtc_cmos serio backlight dm_mod dax btrfs blake2b_generic libcrc32c crc32c_generic crc32c_intel xor raid6_pq
Apr 12 09:06:47 innodellix kernel: CR2: 0000000000000070
Apr 12 09:06:47 innodellix kernel: ---[ end trace 0000000000000000 ]---
Apr 12 09:06:47 innodellix kernel: RIP: 0010:cpufreq_update_limits+0x10/0x30
Apr 12 09:06:47 innodellix kernel: Code: 0f 0b eb b1 66 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 48 8b 05 98 60 a4 01 <48> 8b 40 70 48 85 c0 74 05 ff e0 cc 66 90 e9 0d ff ff ff 66 66 2e
Apr 12 09:06:47 innodellix kernel: RSP: 0000:ffffb3e7402d3e48 EFLAGS: 00010246
Apr 12 09:06:47 innodellix kernel: RAX: 0000000000000000 RBX: ffff8fc501302000 RCX: 0000000000000000
Apr 12 09:06:47 innodellix kernel: RDX: 0000000000000000 RSI: 0000000000000292 RDI: 0000000000000000
Apr 12 09:06:47 innodellix kernel: RBP: ffff8fc501c41000 R08: 0000000000000000 R09: 0000000000000002
Apr 12 09:06:47 innodellix kernel: R10: ffffb3e7402d3dc8 R11: 0000000000000001 R12: 0000000000000000
Apr 12 09:06:47 innodellix kernel: R13: 0000000000000000 R14: ffff8fc5011730c0 R15: ffff8fc545534418
Apr 12 09:06:47 innodellix kernel: FS:  0000000000000000(0000) GS:ffff8fcc6f600000(0000) knlGS:0000000000000000
Apr 12 09:06:47 innodellix kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 12 09:06:47 innodellix kernel: CR2: 0000000000000070 CR3: 0000000147962006 CR4: 0000000000f70ef0
Apr 12 09:06:47 innodellix kernel: PKRU: 55555554
Apr 12 09:06:47 innodellix kernel: note: kworker/0:1[56] exited with irqs disabled
Apr 12 09:06:47 innodellix kernel: ACPI: AC: AC Adapter [AC] (off-line)
```
### Metadata

Well, I could only generate this with previous kernel obviously :)
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9, NixOS, 22.11 (Raccoon), 22.11.3546.5233fd2ba76`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(gurkan): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225855

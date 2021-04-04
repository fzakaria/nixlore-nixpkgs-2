From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu issue with linux kernel 5.11.9
Date: Sun, 04 Apr 2021 13:34:53 +0000
Message-ID: <118460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118460
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This block of text gets spammed into the journal:
```
Apr 04 14:49:13 gaming kernel: ------------[ cut here ]------------
Apr 04 14:49:13 gaming kernel: WARNING: CPU: 3 PID: 1309 at drivers/gpu/drm/ttm/ttm_bo.c:517 ttm_bo_release+0x2bf/0x310 [ttm]
Apr 04 14:49:13 gaming kernel: Modules linked in: fuse af_packet rfcomm xt_CHECKSUM ipt_REJECT nf_reject_ipv4 xt_conntrack xt_tcpudp xt_MASQUERADE nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo ip6table_mangle ip6table_nat ip6table_filter ip6_tables xt_addrtype iptable_mangle br_netfilter iptable_nat nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 overlay libcrc32c cmac algif_hash algif_skcipher mousedev snd_sof_pci af_alg input_leds joydev snd_sof_intel_byt iptable_filter bnep snd_sof_intel_ipc snd_sof_intel_hda_common pwc btusb snd_soc_hdac_hda snd_sof_xtensa_dsp btrtl snd_sof_intel_hda videobuf2_vmalloc btbcm videobuf2_memops snd_sof videobuf2_v4l2 btintel snd_usb_audio snd_soc_skl videobuf2_common hid_generic intel_rapl_msr intel_rapl_common snd_soc_sst_ipc snd_usbmidi_lib bluetooth amdgpu videodev usbhid snd_soc_sst_dsp snd_rawmidi snd_hda_ext_core snd_seq_device snd_soc_acpi_intel_match ecdh_generic rfkill snd_soc_acpi mc hid ecc snd_soc_core snd_hda_codec_realtek snd_hda_codec_generic
Apr 04 14:49:13 gaming kernel:  snd_compress ac97_bus ledtrig_audio led_class snd_hda_codec_hdmi snd_pcm_dmaengine x86_pkg_temp_thermal intel_powerclamp iommu_v2 coretemp snd_hda_intel gpu_sched ee1004 crc32_pclmul ghash_clmulni_intel drm_ttm_helper sch_fq_codel snd_intel_dspcfg aesni_intel ttm iTCO_wdt snd_hda_codec intel_pmc_bxt libaes mei_hdcp crypto_simd watchdog evdev cryptd wmi_bmof intel_wmi_thunderbolt drm_kms_helper mac_hid glue_helper uinput snd_hda_core atkbd rapl libps2 snd_hwdep serio intel_cstate drm intel_uncore snd_pcm cmdlinepart r8169 intel_spi_pci intel_spi agpgart spi_nor nvme snd_timer i2c_algo_bit fb_sys_fops realtek i2c_i801 syscopyarea sysfillrect mdio_devres mei_me snd i2c_smbus sysimgblt nvme_core libphy i2c_core mtd soundcore mei edac_core intel_pch_thermal fan thermal wmi video backlight tiny_power_button pinctrl_cannonlake intel_pmc_core loop button acpi_pad tap macvlan veth bridge stp llc tun kvm_intel kvm irqbypass ip_tables x_tables autofs4 ext4 crc32c_generic crc16 mbcache
Apr 04 14:49:13 gaming kernel:  jbd2 sd_mod t10_pi crc_t10dif crct10dif_generic xhci_pci xhci_pci_renesas xhci_hcd ahci libahci libata usbcore scsi_mod crct10dif_pclmul crct10dif_common crc32c_intel usb_common rtc_cmos dm_mod
Apr 04 14:49:13 gaming kernel: CPU: 3 PID: 1309 Comm: X Tainted: G        W         5.11.9 #1-NixOS
Apr 04 14:49:13 gaming kernel: Hardware name: Gigabyte Technology Co., Ltd. Z390 UD/Z390 UD, BIOS F6 01/16/2019
Apr 04 14:49:13 gaming kernel: RIP: 0010:ttm_bo_release+0x2bf/0x310 [ttm]
Apr 04 14:49:13 gaming kernel: Code: e9 a1 fd ff ff e8 c1 1d ba fb e9 d2 fd ff ff 49 8b 7e 88 b9 30 75 00 00 31 d2 be 01 00 00 00 e8 57 44 ba fb 49 8b 46 d8 eb 9e <0f> 0b 41 c7 86 9c 00 00 00 00 00 00 00 4c 89 ef e8 9c ef ff ff 49
Apr 04 14:49:13 gaming kernel: RSP: 0000:ffff9b9303113b90 EFLAGS: 00010202
Apr 04 14:49:13 gaming kernel: RAX: 0000000000000001 RBX: ffff8c5accb82900 RCX: 0000000000000007
Apr 04 14:49:13 gaming kernel: RDX: 0000000000000001 RSI: 0000000000000246 RDI: ffffffffc0e51ae8
Apr 04 14:49:13 gaming kernel: RBP: ffff8c5a9c405648 R08: ffff8c5a8c08e738 R09: ffff8c621ddec3b8
Apr 04 14:49:13 gaming kernel: R10: ffff8c5a99fa60c0 R11: ffff8c5a99fa60b0 R12: ffffffffc0e51ae8
Apr 04 14:49:13 gaming kernel: R13: ffff8c5accb82800 R14: ffff8c5accb82970 R15: 0000000000000000
Apr 04 14:49:13 gaming kernel: FS:  00007fdb99dcb980(0000) GS:ffff8c621dac0000(0000) knlGS:0000000000000000
Apr 04 14:49:13 gaming kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Apr 04 14:49:13 gaming kernel: CR2: 00007fdb3c20b000 CR3: 000000012f6d0001 CR4: 00000000003706e0
Apr 04 14:49:13 gaming kernel: DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Apr 04 14:49:13 gaming kernel: DR3: 0000000000000000 DR6: 00000000fffe0ff0 DR7: 0000000000000400
Apr 04 14:49:13 gaming kernel: Call Trace:
Apr 04 14:49:13 gaming kernel:  ? dma_resv_init+0x1c/0x40
Apr 04 14:49:13 gaming kernel:  ttm_bo_move_accel_cleanup+0x1f7/0x3f0 [ttm]
Apr 04 14:49:13 gaming kernel:  amdgpu_bo_move+0x161/0x700 [amdgpu]
Apr 04 14:49:13 gaming kernel:  ttm_bo_handle_move_mem+0x90/0x180 [ttm]
Apr 04 14:49:13 gaming kernel:  ttm_bo_validate+0x14c/0x180 [ttm]
Apr 04 14:49:13 gaming kernel:  ? memcg_slab_post_alloc_hook+0x194/0x240
Apr 04 14:49:13 gaming kernel:  amdgpu_bo_fault_reserve_notify+0xc4/0x150 [amdgpu]
Apr 04 14:49:13 gaming kernel:  amdgpu_ttm_fault+0x36/0x80 [amdgpu]
Apr 04 14:49:13 gaming kernel:  __do_fault+0x37/0x90
Apr 04 14:49:13 gaming kernel:  handle_mm_fault+0xd28/0x16c0
Apr 04 14:49:13 gaming kernel:  do_user_addr_fault+0x19f/0x480
Apr 04 14:49:13 gaming kernel:  exc_page_fault+0x5d/0x120
Apr 04 14:49:13 gaming kernel:  ? asm_exc_page_fault+0x8/0x30
Apr 04 14:49:13 gaming kernel:  asm_exc_page_fault+0x1e/0x30
Apr 04 14:49:13 gaming kernel: RIP: 0033:0x7fdb99d10ee6
Apr 04 14:49:13 gaming kernel: Code: bb ff 7f 00 00 66 44 89 54 24 7c 66 44 89 5c 24 7e 8b 7c 24 54 31 d2 eb 07 0f 1f 00 48 83 c1 08 0f b7 33 83 c2 01 49 83 c4 10 <66> 41 89 74 24 f0 0f b7 73 02 66 41 89 74 24 f2 0f b7 33 66 41 89
Apr 04 14:49:13 gaming kernel: RSP: 002b:00007ffe73350a10 EFLAGS: 00010202
Apr 04 14:49:13 gaming kernel: RAX: 0000000000000000 RBX: 00007ffe73350cd0 RCX: 00007ffe73350cd8
Apr 04 14:49:13 gaming kernel: RDX: 0000000000000001 RSI: 0000000000000000 RDI: 0000000000000001
Apr 04 14:49:13 gaming kernel: RBP: 0000000001de6d60 R08: 0000000000000030 R09: 0000000000000030
Apr 04 14:49:13 gaming kernel: R10: 0000000000001908 R11: 0000000000000010 R12: 00007fdb3c20b010
Apr 04 14:49:13 gaming kernel: R13: 0000000002f4e0b0 R14: 0000000003115d98 R15: 0000000000000000
Apr 04 14:49:13 gaming kernel: ---[ end trace 5e3250d3accc4797 ]---
```
I don't see that error with other kernel versions:

`Linux 5.11.8, NixOS, 21.05pre279012.ad47284f8b0 (Okapi)` (previous version)
`Linux 5.10.26, NixOS, 21.05pre279456.04a2b269d89 (Okapi)`
`Linux 5.4.108, NixOS, 21.05pre279456.04a2b269d89 (Okapi)`

**To Reproduce**
Steps to reproduce the behavior:
```
  # use open source driver
  services.xserver.videoDrivers = [ "amdgpu" ];

  # use latest kernel to have best performance
  boot.kernelPackages = pkgs.linuxPackages_latest;
```
**Expected behavior**
No kernel errors in journal.

**Additional context**
The GPU is an AMD Radeon RX 480.

Here is an upstream bug report:

https://bugzilla.kernel.org/show_bug.cgi?id=212425
https://bugzilla.kernel.org/show_bug.cgi?id=212427 (duplicate)

The related changes where reverted in linux 5.11.10, so an update will fix this.

https://cdn.kernel.org/pub/linux/kernel/v5.x/ChangeLog-5.11.10

**Notify maintainers**

@NeQuissimus

This issue was introduced by https://github.com/NixOS/nixpkgs/pull/117483.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.9, NixOS, 21.05pre279456.04a2b269d89 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre279456.04a2b269d89, nixos-hardware, nixos-unstable-21.05pre279456.04a2b269d89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118460

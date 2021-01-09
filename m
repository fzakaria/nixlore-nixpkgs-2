From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 11:46:10 +0000
Message-ID: <108746.c757137682@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757137682
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just updated to latest unstable just to be sure:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 21.03pre262020.f211631c1cb (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(marek): `"nixos-21.03pre257780.e9158eca70a"`
 - channels(root): `"nixos-21.03pre262020.f211631c1cb, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
This is the log from my system:
```
Jan 09 12:37:59 nixos-mainframe systemd[1]: Starting Suspend...
Jan 09 12:37:59 nixos-mainframe systemd-sleep[8161]: Suspending system...
Jan 09 12:37:59 nixos-mainframe kernel: PM: suspend entry (deep)
Jan 09 12:38:03 nixos-mainframe kernel: Filesystems sync: 0.006 seconds
Jan 09 12:38:03 nixos-mainframe kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
Jan 09 12:38:03 nixos-mainframe kernel: OOM killer disabled.
Jan 09 12:38:03 nixos-mainframe kernel: Freezing remaining freezable tasks ... (elapsed 0.000 seconds) done.
Jan 09 12:38:03 nixos-mainframe kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Jan 09 12:38:03 nixos-mainframe kernel: sd 2:0:0:0: [sda] Synchronizing SCSI cache
Jan 09 12:38:03 nixos-mainframe kernel: sd 2:0:0:0: [sda] Stopping disk
Jan 09 12:38:03 nixos-mainframe kernel: PM: pci_pm_suspend(): hcd_pci_suspend+0x0/0x30 [usbcore] returns -16
Jan 09 12:38:03 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_suspend+0x0/0x130 returns -16
Jan 09 12:38:03 nixos-mainframe kernel: PM: Device 0000:0c:00.3 failed to suspend async: error -16
Jan 09 12:38:03 nixos-mainframe kernel: [drm] ring test on 10 succeeded in 12 usecs
Jan 09 12:38:03 nixos-mainframe kernel: [drm] ring test on 10 succeeded in 29 usecs
Jan 09 12:38:03 nixos-mainframe kernel: ata1: failed stop FIS RX (-16)
Jan 09 12:38:03 nixos-mainframe kernel: ata1: SATA link down (SStatus 0 SControl 300)
Jan 09 12:38:03 nixos-mainframe kernel: PM: Some devices failed to suspend, or early wake event detected
Jan 09 12:38:03 nixos-mainframe kernel: ------------[ cut here ]------------
Jan 09 12:38:03 nixos-mainframe kernel: WARNING: CPU: 4 PID: 255 at drivers/ata/libata-eh.c:4146 ata_scsi_port_error_handler+0x83a/0x870 [libata]
Jan 09 12:38:03 nixos-mainframe kernel: Modules linked in: uinput rfcomm fuse xt_MASQUERADE nf_conntrack_netlink nfnetlink xt_addrtype br_netfilter overlay xfrm_user xfrm_>
Jan 09 12:38:03 nixos-mainframe kernel:  amd_iommu_v2 snd_hda_codec_generic rfkill sch_fq_codel iptable_filter ecc snd_usb_audio ledtrig_audio uvcvideo snd_hda_codec_hdmi >
Jan 09 12:38:03 nixos-mainframe kernel:  x_tables autofs4 ext4 crc32c_generic crc16 mbcache jbd2 sd_mod hid_logitech_hidpp hid_logitech_dj hid_generic usbhid hid ahci xhci>
Jan 09 12:38:03 nixos-mainframe kernel: CPU: 4 PID: 255 Comm: scsi_eh_0 Tainted: G           OE     5.4.87 #1-NixOS
Jan 09 12:38:03 nixos-mainframe kernel: Hardware name: System manufacturer System Product Name/ROG STRIX X570-F GAMING, BIOS 0807 07/08/2019
Jan 09 12:38:03 nixos-mainframe kernel: RIP: 0010:ata_scsi_port_error_handler+0x83a/0x870 [libata]
Jan 09 12:38:03 nixos-mainframe kernel: Code: 44 7b 00 00 8b 43 20 e9 44 fe ff ff e8 7f 75 00 00 48 8b 7b 10 e8 66 80 71 c3 49 89 c5 8b 43 20 25 ff ff fb ff e9 dc fc ff ff>
Jan 09 12:38:03 nixos-mainframe kernel: RSP: 0018:ffffa4ee40b0fe30 EFLAGS: 00010246
Jan 09 12:38:03 nixos-mainframe kernel: RAX: 0000000000000282 RBX: ffff8e13b3d84000 RCX: ffffffffc0462200
Jan 09 12:38:03 nixos-mainframe kernel: RDX: 0000000000000001 RSI: 0000000000000282 RDI: 0000000000000282
Jan 09 12:38:03 nixos-mainframe kernel: RBP: 00000000000002aa R08: 0000000000000000 R09: 0000000000000018
Jan 09 12:38:03 nixos-mainframe kernel: R10: 0000000000001232 R11: fffffffffff3d15d R12: ffff8e13b3d84000
Jan 09 12:38:03 nixos-mainframe kernel: R13: ffffa4ee406a3a08 R14: ffff8e13ba764800 R15: ffff8e13b2f88000
Jan 09 12:38:03 nixos-mainframe kernel: FS:  0000000000000000(0000) GS:ffff8e13be900000(0000) knlGS:0000000000000000
Jan 09 12:38:03 nixos-mainframe kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Jan 09 12:38:03 nixos-mainframe kernel: CR2: 00007ffe9935e1a8 CR3: 000000016fc60000 CR4: 00000000003406e0
Jan 09 12:38:03 nixos-mainframe kernel: Call Trace:
Jan 09 12:38:03 nixos-mainframe kernel:  ata_scsi_error+0x91/0xc0 [libata]
Jan 09 12:38:03 nixos-mainframe kernel:  scsi_error_handler+0xbf/0x500 [scsi_mod]
Jan 09 12:38:03 nixos-mainframe kernel:  ? scsi_eh_get_sense+0x1f0/0x1f0 [scsi_mod]
Jan 09 12:38:03 nixos-mainframe kernel:  kthread+0x117/0x130
Jan 09 12:38:03 nixos-mainframe kernel:  ? __kthread_bind_mask+0x60/0x60
Jan 09 12:38:03 nixos-mainframe kernel:  ret_from_fork+0x22/0x40
Jan 09 12:38:03 nixos-mainframe kernel: ---[ end trace 0950864e8b35d750 ]---
Jan 09 12:38:03 nixos-mainframe kernel: sd 2:0:0:0: [sda] Starting disk
Jan 09 12:38:03 nixos-mainframe kernel: [drm] PCIE GART of 512M enabled (table at 0x0000008000300000).
Jan 09 12:38:03 nixos-mainframe kernel: [drm] PSP is resuming...
Jan 09 12:38:03 nixos-mainframe kernel: amdgpu 0000:0b:00.0: sos fw version = 0x100250.
Jan 09 12:38:03 nixos-mainframe kernel: amdgpu 0000:0b:00.0: sos fw version = 0x100250.
Jan 09 12:38:03 nixos-mainframe kernel: [drm] reserve 0x900000 from 0x81fe400000 for PSP TMR
Jan 09 12:38:03 nixos-mainframe kernel: amdgpu: [powerplay] SMU is resuming...
Jan 09 12:38:03 nixos-mainframe kernel: nvme nvme0: 7/0/0 default/read/poll queues
Jan 09 12:38:03 nixos-mainframe kernel: nvme nvme1: 7/0/0 default/read/poll queues
Jan 09 12:38:03 nixos-mainframe kernel: ata4: SATA link down (SStatus 0 SControl 300)
Jan 09 12:38:03 nixos-mainframe kernel: ata1: SATA link down (SStatus 0 SControl 300)
Jan 09 12:38:03 nixos-mainframe kernel: amdgpu: [powerplay] failed send message: EnableAllSmuFeatures (6) response 0xffffffc2
Jan 09 12:38:03 nixos-mainframe kernel: [drm:amdgpu_device_ip_resume_phase2 [amdgpu]] *ERROR* resume of IP block <smu> failed -62
Jan 09 12:38:03 nixos-mainframe kernel: [drm:amdgpu_device_resume [amdgpu]] *ERROR* amdgpu_device_ip_resume failed (-62).
Jan 09 12:38:03 nixos-mainframe kernel: PM: dpm_run_callback(): pci_pm_resume+0x0/0xe0 returns -62
Jan 09 12:38:03 nixos-mainframe kernel: PM: Device 0000:0b:00.0 failed to resume async: error -62
Jan 09 12:38:03 nixos-mainframe kernel: OOM killer enabled.
Jan 09 12:38:03 nixos-mainframe kernel: Restarting tasks ... done.
Jan 09 12:38:03 nixos-mainframe kernel: PM: suspend exit
Jan 09 12:38:03 nixos-mainframe kernel: PM: suspend entry (s2idle)
Jan 09 12:38:03 nixos-mainframe xserver-wrapper[1273]: (WW) AMDGPU(0): flip queue failed: Device or resource busy
Jan 09 12:38:03 nixos-mainframe xserver-wrapper[1273]: (WW) AMDGPU(0): Page flip failed: Device or resource busy
Jan 09 12:38:03 nixos-mainframe xserver-wrapper[1273]: (EE) AMDGPU(0): present flip failed
Jan 09 12:38:03 nixos-mainframe xmonad[3624]: amdgpu: The CS has been rejected, see dmesg for more information (-2).
Jan 09 12:38:03 nixos-mainframe kernel: [drm] schedsdma0 is not ready, skipping
Jan 09 12:38:03 nixos-mainframe kernel: [drm] schedsdma1 is not ready, skipping
Jan 09 12:38:03 nixos-mainframe kernel: BUG: kernel NULL pointer dereference, address: 0000000000000008
```
Looks to be somehow related to admgpu (graphic drivers).

as for the systemd versions for some strage reason I have `246` `247.2` and `246.6` all presnet in nix store (after garbage collection). These are all the packages that mention systemd:
```
dr-xr-xr-x    3 root root 4.0K Jan  1  1970 0f9zknbss4g8lsi5855inqma60hpk5f6-systemd-247.2-man
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 0fr7xa4qf8fwyz7pss1fyjwm80j66vsi-unit-systemd-importd.service
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 1r981b49b3lin050mfrkwxzxixf2sscw-systemd-minimal-246.6
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 1sxyykgl4sk6qcxhhrdvmk9ifsr2mxiy-unit-systemd-journal-flush.service
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 2zxgml1ggfj3pfa380cm65bkq4irl2x1-systemd-minimal-247.2-dev
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 3blaiyq38rf8vg573lq13mhamxv77a29-systemd-246-dev
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 415z4csskvxvi80lvi16v23rnp5086sx-systemd-246
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 48hfdxabiyykhfwbs4ryfa98qxx0vnrj-systemd-247.2-dev
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 4i7s80g57bqha7nna9yqcr50my0fva80-systemd-247.2
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 6lny2x87gmz5sifa6ygvilsqvrihn66h-systemd-minimal-247.2
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 75k95jdcz9j58qdn471dawxigjncwy3z-unit-systemd-nspawn-.service
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 7aa53389d52a35h5f5x79pph0qi7kchz-systemd-246.6
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 8xdl7s4jr9npmi76wsanvzpc4wzhyf9k-unit-systemd-user-sessions.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 an854r56kr3lc440r8j1v3wrqivi4gk9-unit-systemd-timesyncd.service
dr-xr-xr-x    4 root root 4.0K Jan  1  1970 bbrkg1qn8mn5490iganqckrmpzakv6s9-systemd-243.7-lib
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 bzixzmgcacxwq5j5ycqrc38ca4k0f02i-unit-systemd-journald.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 c7hsgswq39jb5c9x42fkzxf4viq2nlwd-unit-systemd-backlight-.service
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 g62ffvfvmh6zn23275a52lkqc42y7n1c-systemd-minimal-247.2
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 gdrqy0z7mai5d6njqms4x3xgl5xly8cz-unit-systemd-vconsole-setup.service
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 gyg6zyw1f0d1ahh1yk0pl18sxwx5a3zc-systemd-246.6
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 hdma2aiwljk3bgc2nxr472jkchmkzppb-systemd-minimal-247.2
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 hm7mlvx8w85ily32c04q2nnfy6dd3gdh-systemd-247.2
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 hnh0v41w4ykq8gycs70myizpf6048iz3-unit-systemd-udev-settle.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 j325yqngji7agislf5b6hzxxsxih20zk-unit-systemd-random-seed.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 jr3p429r66nlxh8dmn55wlwf7gwds44v-unit-systemd-remount-fs.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 jzw570lyiw1zzwqz4yg5hwhpyvs3pgz1-unit-systemd-timedated.service
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 kvsxb0p4qg5s639ngnix9vphcpcr2q2y-systemd-246.6
dr-xr-xr-x    3 root root 4.0K Jan  1  1970 lj8l046ln54ip282078i4m3zaihb93k7-systemd-247.2-man
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 lkzflryr02ahapqln1cwrkkhncwfb91y-systemd-246
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 lradqawgya57r1vlq7wiwgslfp0jvx2l-unit-systemd-modules-load.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 n09lmmp6bdsmynb4555g7h9v36236wcq-unit-systemd-update-utmp.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 n21n1lbdqpdywgqwifqq1dyx6m36yqkg-unit-systemd-sysctl.service
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 n572k0545dyc18vbzczqbrhh7h7rn4x1-systemd-247.2
dr-xr-xr-x    7 root root 4.0K Jan  1  1970 nalsa5dpixk4622s9y588z0mkhy1zijd-systemd-246.6
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 qbjf5sv8k2763ig6d0nxkgjbaz95ccax-unit-systemd-journal-gatewayd.socket
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 rs4fikm02bm8dw5b05hrq3blfpck1baq-unit-systemd-logind.service
dr-xr-xr-x    6 root root 4.0K Jan  1  1970 vwlk07g63fdlmdbvikka1wgb0k9nsg0c-systemd-minimal-246.6
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 yp67r7bk2szvbn0a47jyn82xgmac1ky7-unit-systemd-fsck-.service
dr-xr-xr-x    2 root root 4.0K Jan  1  1970 ypnsrhbbvcrp3gdp59120rr047q7klk2-unit-systemd-udevd.service
-r--r--r--    2 root root 3.1K Jan  1  1970 03xnvfhk2izm8cr4pyclwm8b6jyy91ha-unit-systemd-vconsole-setup.service.drv
-r--r--r--    2 root root  16K Jan  1  1970 0406m7xbvwgzcb0dvaa3q9hy1sgz0nx2-systemd-minimal-247.2.drv
-r--r--r--    2 root root 2.1K Jan  1  1970 0m8al5bnnm5nh03pvav8kvs5sn8j4j49-0013-inherit-systemd-environment-when-calling-generators.patch
-r--r--r--    2 root root 2.8K Jan  1  1970 0sqrkhz87p58y1lslxyvmvykc590mikl-unit-systemd-update-utmp.service.drv
-r--r--r--    2 root root  18K Jan  1  1970 1cnysy58h0v4spv3ijvx4bvx8hm6la2g-systemd-246.6.drv
-r--r--r--    2 root root  18K Jan  1  1970 1kpyf9h10kkkdjcvlpxhfr2csnqspj6k-systemd-247.2.drv
-r--r--r--    2 root root 1.2K Jan  1  1970 2h6n0jd91clv5b3zdx91zvagjs0hya62-0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
-r--r--r--    2 root root  17K Jan  1  1970 30fgn40sgncvl4z3dwwi2dcws3c36idw-systemd-minimal-246.6.drv
-r--r--r--    2 root root 2.9K Jan  1  1970 391iznfbk5d38vxmvr8apgrdygpfi304-unit-systemd-timesyncd.service.drv
-r--r--r--    2 root root  18K Jan  1  1970 4mjz0wdijy294fr7y83a3lfwp1d3vgzz-systemd-246.6.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 5898hilfy3p5qzljvcp8aacdiz5yrz62-update-systemd-resolved.drv
-r--r--r--    3 root root 2.1K Jan  1  1970 58dpqymvy4k0qsm5im2qfjhlqrc6alvd-0012-inherit-systemd-environment-when-calling-generators.patch
-r--r--r--    3 root root 1.2K Jan  1  1970 74sbrvd3sajyka0pxjqc6vjf8m9w1zg4-0014-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
-r--r--r--    2 root root  14K Jan  1  1970 81igyhy94min62mdfvhzig52v0fa96nf-systemd-243.7.drv
-r--r--r--    1 root root  18K Jan  1  1970 8vcxp692f0jfbwmady1s5xasgvbx8z1f-systemd-246.6.drv
-r--r--r--    2 root root 1.5K Jan  1  1970 94g89khd8qm7gcy9zfraf4a3ijfizpx3-unit-systemd-journal-gatewayd.socket.drv
-r--r--r--    2 root root  18K Jan  1  1970 9aama462m2cbcncfy25kglm15qx4w50a-systemd-245.6.drv
-r--r--r--    2 root root 2.9K Jan  1  1970 9psay1frs2cr5g72q4xrdxd2c6wv27zp-unit-systemd-sysctl.service.drv
-r--r--r--    2 root root  14K Jan  1  1970 a3bjhh045lknbbfzdl3lxnjp0f8v8xy4-systemd-243.7.drv
-r--r--r--    2 root root  764 Jan  1  1970 acgglmm3hxil4s0chqpnlwmqcwq3z3fb-0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
-r--r--r--    2 root root 7.0K Jan  1  1970 ahcwg4h9s7q441m9a8gr83h0p6ln5bg6-unit-systemd-udevd.service.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 axkz5akdc5i74gww7n4b1s4lgikyc7cw-unit-systemd-importd.service.drv
-r--r--r--    3 root root 2.1K Jan  1  1970 b8xvhr6my7b9dxk7sknhh9nyg7awva3a-0013-inherit-systemd-environment-when-calling-generators.patch
-r--r--r--    2 root root  18K Jan  1  1970 bckldhb7pwa4rsmfg8dyfyvwkd65s5qj-systemd-247.2.drv
-r--r--r--    2 root root  16K Jan  1  1970 bkyznz53rym0halv6nw405435yi6fl5q-systemd-minimal-247.2.drv
-r--r--r--    2 root root  16K Jan  1  1970 c3zfv6w642cjbklhbjzn940556zmh6b7-systemd-minimal-246.6.drv
-r--r--r--    2 root root 3.0K Jan  1  1970 c4q8lwhhsibnd45imd0wfkxi7fxi09wq-unit-systemd-journald.service.drv
-r-xr-xr-x    4 root root  731 Jan  1  1970 c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh
-r--r--r--    2 root root 2.1K Jan  1  1970 cwnjjxjp6qnr8bx36gk0flmnirwiwg05-0013-inherit-systemd-environment-when-calling-generators.patch
-r--r--r--    2 root root 2.9K Jan  1  1970 d78c1v7b3a269wiqkxqm4f5d9320vrpc-unit-systemd-remount-fs.service.drv
-r--r--r--    2 root root  18K Jan  1  1970 d8yz7023a2s4xdmcjpvwwkq0nxywqngh-systemd-247.2.drv
-r--r--r--    2 root root 3.0K Jan  1  1970 dbwm8ygq6hbdyrh3w91mf09swd0g4hv8-unit-systemd-modules-load.service.drv
-r--r--r--    2 root root  13K Jan  1  1970 fj89fqqi0dlw5q2cf8nz84123hsn8cf9-systemd-243.drv
-r--r--r--    2 root root  16K Jan  1  1970 fn5yiyng5mzx1m61lzg7wfnnnisv89m2-systemd-minimal-246.6.drv
-r--r--r--    3 root root  764 Jan  1  1970 fvxxj862isadm35j4rmgfmhd21qb8448-0015-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
-r--r--r--    3 root root  764 Jan  1  1970 fyjc1w4d34ydpgvbxgkbc7sadby7dp91-0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
-r--r--r--    2 root root 2.9K Jan  1  1970 g4gnj5qfgylxq01m8rw6zc63i2pz107m-unit-systemd-random-seed.service.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 hf7344c237i9kq0fvjv6vj1xynkii05v-unit-systemd-backlight-.service.drv
-r--r--r--    2 root root  569 Jan  1  1970 i31w5181h88adkvmsda8i8g8cxq1pngj-systemd-user.pam
-r--r--r--    2 root root  18K Jan  1  1970 khma2h1iagsvngs256mrkbb4y1yjpz91-systemd-246.6.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 l97i9k76igrjb3yhxj59jyifjd8ab38j-unit-systemd-journal-flush.service.drv
-r--r--r--    2 root root  18K Jan  1  1970 lzc5h6cc63fsppc9hava1y1ds675jjyz-systemd-246.6.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 m66wxmxcv2sv1rfg37cfr9vqf13vzwfm-unit-systemd-logind.service.drv
-r--r--r--    2 root root 3.0K Jan  1  1970 n75bac14lc9yqpslq2cbkrv8s9m3dj9z-unit-systemd-nspawn-.service.drv
-r--r--r--    1 root root  16K Jan  1  1970 nfky7sx45mdj03p6mzky7qjp5m74xaa1-systemd-minimal-246.6.drv
-r--r--r--    2 root root 2.4K Jan  1  1970 nxdxywxayzj0jmaf4rcrh677kh1kmish-systemd-default-tmpfiles.drv
-r--r--r--    2 root root  764 Jan  1  1970 nzrpn4sxk3i8zxsrzhndlxkf92kjcn93-0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
-r--r--r--    2 root root  18K Jan  1  1970 pv64vyzkl4vl4vr1hll2222qb18iq5ql-systemd-246.6.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 r8fg24hdavbyrbldjg906n9v7qkl5px1-systemd-debian-patches.tar.xz.drv
-r--r--r--    2 root root  18K Jan  1  1970 rhb61hfncpcdjisxcgsmvw0qii1kaw9q-systemd-246.drv
-r--r--r--    2 root root  16K Jan  1  1970 vf9wg217gwkfchaf3nm1y8fs7d8hnb8b-systemd-minimal-247.2.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 vvywcslj731m1x31gx3cvp4z7ivyzalr-unit-systemd-user-sessions.service.drv
-r--r--r--    2 root root 3.0K Jan  1  1970 x0js3sjvzwmi5brx0q19575xd15xm1p4-unit-systemd-fsck-.service.drv
-r--r--r--    2 root root 2.8K Jan  1  1970 x1gn26qg0qgygs0dfk4bky52nvbqbx7s-unit-systemd-udev-settle.service.drv
-r--r--r--    2 root root 1.2K Jan  1  1970 x48bw3jqpndwrjnn3d1xb4lrnczf5sfr-0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
-r--r--r--    2 root root  13K Jan  1  1970 xs8i4xv683va9fw8bfk2ws29ygxjcccn-systemd-239.20190219.drv
-r--r--r--    2 root root 2.3K Jan  1  1970 y2ypw5yrixbrxwrnsgw1p449nnmm1qw5-systemd-user.pam.drv
-r--r--r--    3 root root 1.2K Jan  1  1970 y85gdamh4hz45lag9y5chxsbm4wzrazb-0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
-r--r--r--    2 root root 2.8K Jan  1  1970 yabm983mpsk86wdlmkc2c14x4j693kgy-unit-systemd-timedated.service.drv
-r--r--r--    2 root root  14K Jan  1  1970 yfb3qpv244hn39ai8nlyp313ra2bs12m-systemd-243.7.drv
-r--r--r--    2 root root  18K Jan  1  1970 z1469dx9gj6xi8r2cspnjipkxpq4aa05-systemd-246.drv
```

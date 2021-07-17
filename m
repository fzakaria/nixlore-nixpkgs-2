From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RPI4 / usb-storage & xhci_hcd & swiotlb buffer problem filling systemd journal with SSD on USB
Date: Sat, 17 Jul 2021 21:26:36 +0000
Message-ID: <130499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130499
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have a RPI4b 8Gb booting from SD, with SSD on USB 3

- SSD is a CT1000MX500SSD1 1Tb from Crucial, and adaptater is Startech ‎USB312SAT3CB 3.1

- UAS don't work well (full of error), i add usb-storage kernel quirks to use SSD with usb-storage... (well explained by https://jamesachambers.com/new-raspberry-pi-4-bootloader-usb-network-boot-guide/ ) => my message with solution on reddit : https://www.reddit.com/r/NixOS/comments/okpz7w/rpi4_nixos_quirks_for_ssd_with_usb3_uasp_problem/

- I install Nixos 21.05 using this great tutorial (https://nix.dev/tutorials/installing-nixos-on-a-raspberry-pi#) with on of the latest built from hydra : Linux nixos 5.10.48 #1-NixOS SMP Wed Jul 7 12:27:50 UTC 2021 aarch64 GNU/Linux

- I boot on nix on SD, and my SSD is mounted on `/dev/sda` with two partition `/dev/sda1` and `/dev/sda2`. When i run some dd command on `/dev/sda`, for example to prepare partition to LUKS by filling `sda2` with zero (`dd if=/dev/zero of=/dev/sda2 bs=1M status=progress`), some time passing (15/20 minutes), dd progress, and  then i'm hurting multiple/lot of errors before system crashing (see screenshoot)

My system journal is full (4gb) of these messages :
 
```

 WARNING: CPU: 0 PID: 200 at drivers/mmc/host/sdhci.c:1143 sdhci_prepare_data.isra.0+0x298/0x700
Modules linked in: dm_crypt aes_neon_bs aes_neon_blk encrypted_keys trusted mousedev uas bcm2835_v4l2(C) bcm2835_mm>
CPU: 0 PID: 200 Comm: kworker/0:2H Tainted: G        WC        5.10.48 #1-NixOS
Hardware name: Raspberry Pi 4 Model B (DT)
Workqueue: kblockd blk_mq_run_work_fn
 Workqueue: kblockd blk_mq_run_work_fn
 pstate: a0000085 (NzCv daIf -PAN -UAO -TCO BTYPE=--)
 pc : sdhci_prepare_data.isra.0+0x298/0x700
 lr : sdhci_prepare_data.isra.0+0x1b0/0x700
 sp : ffff80001304b8c0
 x29: ffff80001304b8c0 x28: ffff0001022c3000 
 x27: ffff0001022e6e48 x26: 0000000000000000 
 x25: 0000000000000000 x24: 000000000000000b 
 x23: ffff0001022e6fd0 x22: ffff0001019a3a00 
 x21: ffff0001019a3a00 x20: ffff0001022e7040 
 x19: ffff000100a11580 x18: 0000000000000000 
 x17: 0000000000000000 x16: 00000000000044ea 
 x15: 0000000000000000 x14: 0000000000000004 
 x13: 001fffffffffffff x12: ffff0001f635c000 
 x11: 0000000000000080 x10: 0000000000000004 
 x9 : ffff8000101450b4 x8 : 0000000000000000 
 x7 : 0000000000001000 x6 : 00000000000071b4 
 x5 : 0000000000000030 x4 : 0000000000000000 
 x3 : 0000000000007f4a x2 : 4bcfbe2ed599dd00 
 x1 : 0000000000000000 x0 : 00000000ffffffe4 
 Call trace:
  sdhci_prepare_data.isra.0+0x298/0x700
  sdhci_send_command+0x444/0x878
  sdhci_send_command_retry+0x50/0x190
  sdhci_request+0xa0/0x128
  __mmc_start_request+0x84/0x1b8
  mmc_start_request+0x9c/0xc8
  mmc_blk_mq_issue_rq+0x32c/0x940
  mmc_mq_queue_rq+0x150/0x358
  blk_mq_dispatch_rq_list+0x10c/0x828
  __blk_mq_do_dispatch_sched+0x208/0x280
  __blk_mq_sched_dispatch_requests+0x1b0/0x1f8
  blk_mq_sched_dispatch_requests+0x40/0x80
  __blk_mq_run_hw_queue+0xa0/0x120
  blk_mq_run_work_fn+0x28/0x38
  process_one_work+0x1d0/0x498
  worker_thread+0x148/0x4e8
  kthread+0x104/0x130
  ret_from_fork+0x10/0x34
 ---[ end trace 1a64860efc12ff75 ]---
swiotlb_tbl_map_single: 6196 callbacks suppressed
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buaffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)
 xhci_hcd 0000:01:00.0: swiotlb buffer is full (sz: 512 bytes), total 32768 (slots), used 32768 (slots)

....
```

**Expected behavior**

A working dd command that don't crash the system to use correctly my SSD ...

**Screenshots**

![Capture d’écran du 2021-07-17 21-57-35](https://user-images.githubusercontent.com/466329/126049603-7f09d84e-91b2-4999-be68-9d9d2bada9ba.png)

![Capture d’écran du 2021-07-17 21-57-19](https://user-images.githubusercontent.com/466329/126049604-3499e889-2995-4802-8256-cb1f4a2e56d6.png)

I don't know this is perhaps a problem of 5.10 kernel ...
I crosspost [here](https://www.reddit.com/r/NixOS/comments/omctp3/rpi4_nixos_native_2105_and_ssd_by_usb3/) to multiply chance of answer ... 

**Notify maintainers**
@domenkozar 

**Metadata**

- system: `"aarch64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11pre302179.53079ed9131 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`_


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130499

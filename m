From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Fri, 08 Sep 2023 18:17:13 +0000
Message-ID: <252348.c1712058174@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1712058174
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the `bcachefsEncrypted` test might be some sort of missing module, as it happens before the passphrase can be entered, but again, works fine on my hardware.

**Log**
```console
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.415014] Trying to unpack rootfs image as initramfs...
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.418606] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x7350bad78bd, max_idle_ns: 881591017007 ns
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.421812] Initialise system trusted keyrings
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.424727] workingset: timestamp_bits=40 max_order=18 bucket_order=0
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.425640] zbud: loaded
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.426276] Key type asymmetric registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.426895] Asymmetric key parser 'x509' registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.427612] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 252)
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.431526] io scheduler mq-deadline registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.432173] io scheduler kyber registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.436712] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.437749] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.439397] amd_pstate: the _CPC object is not present in SBIOS or ACPI disabled
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.440476] drop_monitor: Initializing network drop monitor service
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.460351] NET: Registered PF_INET6 protocol family
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.492837] Freeing initrd memory: 14060K
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.493764] Segment Routing with IPv6
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.494320] In-situ OAM (IOAM) with IPv6
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.495108] IPI shorthand broadcast: enabled
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.497371] sched_clock: Marking stable (361013058, 135490020)->(537103830, -40600752)
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.498634] registered taskstats version 1
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.499269] Loading compiled-in X.509 certificates
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.501943] Key type .fscrypt registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.502534] Key type fscrypt-provisioning registered
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.503361] clk: Disabling unused clocks
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.504824] Freeing unused decrypted memory: 2036K
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.505873] Freeing unused kernel image (initmem) memory: 2928K
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.506696] Write protecting the kernel read-only data: 24576k
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.507746] Freeing unused kernel image (rodata/data gap) memory: 1092K
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.552528] x86/mm: Checked W+X mappings: passed, no W+X pages found.
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.553398] Run /init as init process
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.604163] device-mapper: ioctl: 4.48.0-ioctl (2023-03-01) initialised: dm-devel@redhat.com
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.665828] rtc_cmos 00:05: RTC can wake from S4
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.672342] rtc_cmos 00:05: registered as rtc0
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.674312] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.675399] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.682636] Floppy drive(s): fd0 is 2.88M AMI BIOS
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.688186] serio: i8042 KBD port at 0x60,0x64 irq 1
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.694020] serio: i8042 AUX port at 0x60,0x64 irq 12
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.695037] FDC 0 is a S82078B
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.727941] SCSI subsystem initialized
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.773044] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.774803] scsi host0: ata_piix
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.776143] ACPI: \_SB_.LNKC: Enabled at IRQ 11
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.781532] scsi host1: ata_piix
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.782087] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc100 irq 14
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.783017] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc108 irq 15
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.809363] ACPI: \_SB_.LNKD: Enabled at IRQ 10
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.866435] ACPI: \_SB_.LNKA: Enabled at IRQ 10
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.896718] ACPI: \_SB_.LNKB: Enabled at IRQ 11
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.937609] ata2: found unknown device (class 0)
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.938808] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.940359] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.976081] virtio_blk virtio3: 1/0/0 default/read/poll queues
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.977411] virtio_blk virtio3: [vda] 16777216 512-byte logical blocks (8.59 GB/8.00 GiB)
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.988696]  vda: vda1 vda2 vda3
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.991042] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [    0.992089] cdrom: Uniform CD-ROM driver Revision: 3.20
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.284489] raid6: avx2x4   gen() 35995 MB/s
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.301489] raid6: avx2x2   gen() 31245 MB/s
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.318488] raid6: avx2x1   gen() 28992 MB/s
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.319110] raid6: using algorithm avx2x4 gen() 35995 MB/s
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.336488] raid6: .... xor() 6512 MB/s, rmw enabled
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.337188] raid6: using avx2x2 recovery algorithm
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.341039] xor: automatically using best checksumming function   avx
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.423261] Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000100
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.424346] CPU: 0 PID: 1 Comm: init Not tainted 6.5.1 #1-NixOS
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.425161] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.2-0-gea1b7a073390-prebuilt.qemu.org 04/01/2014
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.426687] Call Trace:
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.427094]  <TASK>
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.427455]  dump_stack_lvl+0x47/0x60
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.428008]  panic+0x321/0x340
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.428483]  ? srso_alias_return_thunk+0x5/0x7f
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.429136]  do_exit+0x959/0xad0
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.429632]  ? handle_mm_fault+0x9e/0x350
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.430227]  do_group_exit+0x31/0x80
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.430764]  __x64_sys_exit_group+0x18/0x20
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.431372]  do_syscall_64+0x3e/0x90
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.431913]  entry_SYSCALL_64_after_hwframe+0x6e/0xd8
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.432621] RIP: 0033:0x7f29370de2ed
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.433159] Code: 01 48 83 c8 ff c3 0f 1f 80 00 00 00 00 f3 0f 1e fa 48 8b 35 1d 4b 10 00 ba e7 00 00 00 eb 07 66 0f 1f 44 00 00 f4 89 d0 0f 05 <48> 3d 00 f0 ff ff 76 f3 f7 d8 64 89 06 eb ec 0f 1f 40 00 f3 0f 1e
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.435598] RSP: 002b:00007ffe38f26538 EFLAGS: 00000202 ORIG_RAX: 00000000000000e7
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.436663] RAX: ffffffffffffffda RBX: 00007ffe38f27f04 RCX: 00007f29370de2ed
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.437618] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.438574] RBP: 0000000000000004 R08: 00007ffe38f26540 R09: 0000000000000004
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.439528] R10: 2c235966ea7f85ca R11: 0000000000000202 R12: 0000000000000000
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.440483] R13: 00007ffe38f26920 R14: 0000000000000000 R15: 00007f293732e000
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.441441]  </TASK>
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.441873] Kernel Offset: 0x10800000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
vm-test-run-installer-bcachefs-encrypted> boot-after-install # [   22.443316] Rebooting in 1 seconds..
vm-test-run-installer-bcachefs-encrypted> cleanup
vm-test-run-installer-bcachefs-encrypted> (finished: cleanup, in 0.01 seconds)
vm-test-run-installer-bcachefs-encrypted> Traceback (most recent call last):
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-installer-bcachefs-encrypted>     sys.exit(main())
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 118, in main
vm-test-run-installer-bcachefs-encrypted>     driver.run_tests()
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 147, in run_tests
vm-test-run-installer-bcachefs-encrypted>     self.test_script()
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 143, in test_script
vm-test-run-installer-bcachefs-encrypted>     exec(self.tests, symbols, None)
vm-test-run-installer-bcachefs-encrypted>   File "<string>", line 90, in <module>
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 1000, in wait_for_text
vm-test-run-installer-bcachefs-encrypted>     retry(screen_matches)
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 127, in retry
vm-test-run-installer-bcachefs-encrypted>     if fn(False):
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 989, in screen_matches
vm-test-run-installer-bcachefs-encrypted>     variants = self.get_screen_text_variants()
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 964, in get_screen_text_variants
vm-test-run-installer-bcachefs-encrypted>     return self._get_screen_text_variants([0, 1, 2])
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 949, in _get_screen_text_variants
vm-test-run-installer-bcachefs-encrypted>     self.send_monitor_command(f"screendump {screenshot_path}")
vm-test-run-installer-bcachefs-encrypted>   File "/nix/store/6r0xcazpyd0c1y3948yaydglhkqbrhky-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 426, in send_monitor_command
vm-test-run-installer-bcachefs-encrypted>     self.monitor.send(message)
vm-test-run-installer-bcachefs-encrypted> BrokenPipeError: [Errno 32] Broken pipe
```

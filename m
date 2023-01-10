From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Tue, 10 Jan 2023 22:58:04 +0000
Message-ID: <102512.c1378003833@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#issuecomment-1378003833
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this with 14.2.1 and Linux 5.15 and the driver tripped over itself. :(

My patches are [here](https://github.com/blitz/nixpkgs/tree/blackmagic).
```
Jan 10 23:53:59 babylon kernel: blackmagic: module license 'Proprietary' taints kernel.
Jan 10 23:53:59 babylon kernel: Disabling lock debugging due to kernel taint
Jan 10 23:53:59 babylon kernel: blackmagic: Loading driver (version: 12.4.1a15)
Jan 10 23:53:59 babylon kernel: BlackmagicIO: Driver version 12.4.1a15 loading
Jan 10 23:53:59 babylon kernel: blackmagic-io 0000:04:00.0: enabling device (0000 -> 0002)
Jan 10 23:53:59 babylon kernel: BlackmagicIO: Enabled device "UltraStudio Recorder 3G" x1/5 GT/s (4988d840,5e0400) FW Date: 05-24 22:17
Jan 10 23:53:59 babylon kernel: blackmagic-io 0000:04:00.0: swiotlb buffer is full (sz: 3072000 bytes), total 32768 (slots), used 0 (slots)
Jan 10 23:53:59 babylon kernel: IOBufferMemoryDescriptor::busMap failed
Jan 10 23:53:59 babylon kernel: kIOMDDMAMap failed (0x3fe)
Jan 10 23:53:59 babylon kernel: BlackmagicIO: Failed to get physical address for segment (ret=0x3fe descLen=3072000 offset=0)
Jan 10 23:53:59 babylon kernel: BlackmagicIO: init[71]: Failed to configure DMA
Jan 10 23:53:59 babylon kernel: BlackmagicIO: configureEnginesAndInterfaces[195]: Failed to create audio input sample buffer
Jan 10 23:53:59 babylon kernel: BlackmagicIO: start[118]: Failed to configure DMA engines and A/V interfaces
Jan 10 23:53:59 babylon kernel: ------------[ cut here ]------------
Jan 10 23:53:59 babylon kernel: kernel BUG at drivers/pci/msi.c:369!
Jan 10 23:53:59 babylon kernel: invalid opcode: 0000 [#1] SMP NOPTI
Jan 10 23:53:59 babylon kernel: CPU: 7 PID: 717 Comm: systemd-modules Tainted: P           O      5.15.86 #1-NixOS
Jan 10 23:53:59 babylon kernel: Hardware name: TUXEDO TUXEDO Book XP14 Gen12/NV4XMB,ME,MZ, BIOS 1.07.14RTR1 08/24/2021
Jan 10 23:53:59 babylon kernel: RIP: 0010:free_msi_irqs+0x11c/0x140
Jan 10 23:53:59 babylon kernel: Code: cc 8b 43 14 85 c0 0f 84 32 ff ff ff 31 ed eb 0f 83 c5 01 39 6b 14 0f 86 22 ff ff ff 8b 7b 10 01 ef e8 88 3a c0 ff 84 c0 >
Jan 10 23:53:59 babylon kernel: RSP: 0018:ffffa18a806dbb80 EFLAGS: 00010202
Jan 10 23:53:59 babylon kernel: RAX: 0000000000000001 RBX: ffff8de9012c4400 RCX: 0000000000000000
Jan 10 23:53:59 babylon kernel: RDX: ffff8de901edd240 RSI: ffff8de901edd358 RDI: 000000000000009e
Jan 10 23:53:59 babylon kernel: RBP: 0000000000000000 R08: ffff8de94937ec00 R09: ffffffffa9138fe0
Jan 10 23:53:59 babylon kernel: R10: 0000000000000000 R11: 0000000000000000 R12: ffff8de909f8f2f0
Jan 10 23:53:59 babylon kernel: R13: ffff8de909f8f000 R14: ffff8de94b949d28 R15: ffffa18a806dbe78
Jan 10 23:53:59 babylon kernel: FS:  00007f6911bd1c40(0000) GS:ffff8df0915c0000(0000) knlGS:0000000000000000
Jan 10 23:53:59 babylon kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Jan 10 23:53:59 babylon kernel: CR2: 00007f7882203dcd CR3: 000000014b520004 CR4: 0000000000770ee0
Jan 10 23:53:59 babylon kernel: PKRU: 55555554
Jan 10 23:53:59 babylon kernel: Call Trace:
Jan 10 23:53:59 babylon kernel:  <TASK>
Jan 10 23:53:59 babylon kernel:  bm_pci_stop+0x20/0x30 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  _ZN11IOPCIDevice4stopEP9IOService+0x4f/0x70 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  ? bmio_device_init+0x15f/0x190 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  ? pci_scan_child_bus_extend+0x27d/0x2a0
Jan 10 23:53:59 babylon kernel:  ? bmio_device_alloc+0x67/0xb0 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  ? bmio_probe+0xa/0x20 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  ? local_pci_probe+0x3f/0x80
Jan 10 23:53:59 babylon kernel:  ? __cond_resched+0x16/0x50
Jan 10 23:53:59 babylon kernel:  ? pci_device_probe+0xfe/0x1c0
Jan 10 23:53:59 babylon kernel:  ? really_probe+0x1f6/0x3f0
Jan 10 23:53:59 babylon kernel:  ? __driver_probe_device+0x105/0x180
Jan 10 23:53:59 babylon kernel:  ? driver_probe_device+0x1e/0x90
Jan 10 23:53:59 babylon kernel:  ? __driver_attach+0x9d/0x1e0
Jan 10 23:53:59 babylon kernel:  ? __device_attach_driver+0x110/0x110
Jan 10 23:53:59 babylon kernel:  ? __device_attach_driver+0x110/0x110
Jan 10 23:53:59 babylon kernel:  ? bus_for_each_dev+0x75/0xc0
Jan 10 23:53:59 babylon kernel:  ? bus_add_driver+0x13a/0x200
Jan 10 23:53:59 babylon kernel:  ? driver_register+0x8f/0xf0
Jan 10 23:53:59 babylon kernel:  ? 0xffffffffc12cf000
Jan 10 23:53:59 babylon kernel:  ? bmio_init+0x48/0x1000 [blackmagic_io]
Jan 10 23:53:59 babylon kernel:  ? do_one_initcall+0x41/0x1d0
Jan 10 23:53:59 babylon kernel:  ? __cond_resched+0x16/0x50
Jan 10 23:53:59 babylon kernel:  ? kmem_cache_alloc_trace+0x44/0x3d0
Jan 10 23:53:59 babylon kernel:  ? do_init_module+0x4c/0x250
Jan 10 23:53:59 babylon kernel:  ? __do_sys_init_module+0x12e/0x1b0
Jan 10 23:53:59 babylon kernel:  ? do_syscall_64+0x38/0x90
Jan 10 23:53:59 babylon kernel:  ? entry_SYSCALL_64_after_hwframe+0x61/0xcb
Jan 10 23:53:59 babylon kernel:  </TASK>

```

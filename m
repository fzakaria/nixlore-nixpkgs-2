From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use unmodified (blob-free) U-Boot for the Rock64 board
Date: Sun, 21 Nov 2021 00:50:23 +0000
Message-ID: <145506.c974733959@nixpkgs.nixlore.dev>
In-Reply-To: <145506@nixpkgs.nixlore.dev>
References: <145506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145506#issuecomment-974733959
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a bit of trouble with this.

TL;DR:
- Random reset and kernel oops, but now it's now been running for 10 minutes or so without issues. I'll leave it going for a bit and see if anything else happens.
- Wasn't sure exactly how to do the `nix eval`, the command I tried eventually reports an error. What should I try instead?

---

Creating a bootable SD card as before but using `u-boot-rockchip.bin` from my branch with this change, I tried to run these on my 4 GB Rock64:

- `nixos-generate-config` to get a NixOS system configuration to evaluate.
- `nix-shell -p tmux memtester`
- In one tmux pane: `while true; do nix --extra-experimental-features 'nix-command' eval -f '<nixpkgs/nixos>' system; done`
- In another tmux pane: `sudo memtester 2G`

---

I had a random reset shortly after booting into Linux the first time, and a kernel oops the second time:

Kernel output
```
[  134.892091] ------------[ cut here ]------------
[  134.892104] kernel BUG at lib/radix-tree.c:442!
[  134.892524] kernel BUG at lib/radix-tree.c:442!
[  134.892937] Internal error: Oops - BUG: 0 [#1] SMP
[  134.894158] Modules linked in: cfg80211 ip6_tables rfkill 8021q xt_conntrack nf_conntrack garp mrp nf_defrag_ipv6 nf_defrag_ipv4 xt_tcpudp snd_soc_hdmi_codec hantro_vpu(C) dw_hdmi_cec dw_hdmi_i2s_audio ip6t_rpfilter v4l2_h264 ipt_rpfilter v4l2_mem2mem gpio_ir_recv videobuf2_vmalloc xt_pkttype crct10dif_ce nft_compat videobuf2_dma_contig snd_soc_spdif_tx videobuf2_memops videobuf2_v4l2 dwmac_rk stmmac_platform stmmac rc_core rtc_rk808 videobuf2_common snd_soc_rk3328 gpio_syscon pcs_xpcs nft_counter phy_rockchip_inno_hdmi lima videodev gpu_sched mc snd_soc_rockchip_i2s snd_soc_simple_card snd_soc_rockchip_pcm snd_soc_simple_card_utils snd_soc_rockchip_spdif uio_pdrv_genirq uio rockchip_thermal nf_tables libcrc32c nfnetlink sch_fq_codel zfs(PO) zunicode(PO) zzstd(O) zlua(O) zcommon(PO) znvpair(PO) zavl(PO) icp(PO) spl(O) tap macvlan bridge stp llc fuse ip_tables x_tables rockchipdrm dw_hdmi dw_mipi_dsi cec analogix_dp drm_kms_helper drm dm_mod
[  134.901634] CPU: 1 PID: 0 Comm: swapper/1 Tainted: P         C O      5.15.2 #1-NixOS
[  134.902334] Hardware name: Pine64 Rock64 (DT)
[  134.902724] pstate: 200000c5 (nzCv daIF -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
[  134.903343] pc : radix_tree_extend+0x12c/0x1b0
[  134.903750] lr : radix_tree_extend+0xe0/0x1b0
[  134.904141] sp : ffff80001000bdc0
[  134.904437] x29: ffff80001000bdc0 x28: ffff800012bdafa0 x27: ffff0000fe765438
[  134.905073] x26: 0000000000000000 x25: 0000000000000001 x24: ffffffffffffffff
[  134.905710] x23: 00000000fe7653e0 x22: ffff0000fe7658d0 x21: ffff800012bdafa0
[  134.906345] x20: 0000000013a1bc20 x19: 0000000013a1bc3e x18: 0000000000000000
[  134.906982] x17: ffff8000ec833000 x16: ffff80001000c000 x15: 00003d08f7ff2c00
[  134.907618] x14: 0000000000017700 x13: fffffffffff938d8 x12: 003d08f7ff3dc24c
[  134.908255] x11: 0000000000000000 x10: 0000000000000008 x9 : 0000000000000000
[  134.908893] x8 : ffff00000b478488 x7 : 0000000000000000 x6 : 000000000000003f
[  134.909530] x5 : 0000000000000040 x4 : fffffffffffffff0 x3 : 0000000000000000
[  134.910166] x2 : 00000000ffff8000 x1 : 0000000000000001 x0 : ffff00000b478248
[  134.910803] Call trace:
[  134.911027]  radix_tree_extend+0x12c/0x1b0
[  134.911399]  timerqueue_del+0x48/0x70
[  134.911731]  __remove_hrtimer+0x5c/0xa0
[  134.912079]  __hrtimer_run_queues+0xf8/0x2e0
[  134.912466]  hrtimer_interrupt+0x11c/0x308
[  134.912835]  arch_timer_handler_phys+0x3c/0x50
[  134.913237]  handle_percpu_devid_irq+0x90/0x1c8
[  134.913645]  handle_domain_irq+0x68/0x98
[  134.914002]  gic_handle_irq+0x70/0xa0
[  134.914332]  call_on_irq_stack+0x28/0x50
[  134.914687]  do_interrupt_handler+0x5c/0x68
[  134.915065]  el1_interrupt+0x30/0x48
[  134.915390]  el1h_64_irq_handler+0x18/0x28
[  134.915757]  el1h_64_irq+0x78/0x7c
[  134.916065]  cpuidle_enter_state+0xbc/0x398
[  134.916442]  cpuidle_enter+0x40/0x58
[  134.916766]  call_cpuidle+0x24/0x48
[  134.917083]  do_idle+0x200/0x268
[  134.917375]  cpu_startup_entry+0x2c/0x78
[  134.917729]  secondary_start_kernel+0x160/0x170
[  134.918137]  __secondary_switched+0x90/0x94
[  134.918520] Code: 7101029f b2400021 f9011c01 54fffb69 (d4210000)
[  134.919065] ---[ end trace e2e6d933ad4ef4ff ]---
[  134.919478] Kernel panic - not syncing: Oops - BUG: Fatal exception in interrupt
[  134.920131] SMP: stopping secondary CPUs
[  136.087151] SMP: failed to stop secondary CPUs 0-1
[  136.087583] Kernel Offset: disabled
[  136.087894] CPU features: 0x00001001,00000846
[  136.088282] Memory Limit: none
[  136.088558] ---[ end Kernel panic - not syncing: Oops - BUG: Fatal exception in interrupt ]---
```
---

Running `nix --extra-experimental-features 'nix-command' eval -f '<nixpkgs/nixos>' system` for the system eval, I consistently got this error:
```
error: anonymous function at /nix/store/cvsr7m4mr31brf7x4j2yqzvgk6hlx24a-nixos-21.11pre332033.715f6341195/nixos/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'meta' 

       at /nix/store/cvsr7m4mr31brf7x4j2yqzvgk6hlx24a-nixos-21.11pre332033.715f6341195/nixos/pkgs/build-support/fetchzip/default.nix:22:2:

           21|
           22| (fetchurl (let 
             |  ^                                                                                                                                        
           23|   tmpFilename =
(use '--show-trace' to show detailed location information)
```
Running with the `--debug` flag shows it is definitely going through a whole lot of files though.

---

Versions:

Rock64 v2.0 4 GB

`ubootRock64` from 0a2a148b5613ef49cc5632b226195c0a6569d2c6
`/nix/store/xvfh8jygsp070jx1jj89v9wywapk2h55-uboot-rock64-rk3328_defconfig-aarch64-unknown-linux-gnu-2021.10`
```
[nixos@nixos:~]$ nix --version
nix (Nix) 2.4 

[nixos@nixos:~]$ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"21.11pre332033.715f6341195"
```

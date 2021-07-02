From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.3 -> 21.1.4
Date: Fri, 02 Jul 2021 17:40:15 +0000
Message-ID: <128873.c873157773@nixpkgs.nixlore.dev>
In-Reply-To: <128873@nixpkgs.nixlore.dev>
References: <128873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128873#issuecomment-873157773
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@vcunat thanks for looking into that. I forgot to look before `machine: waiting for alice@machine to appear on screen` when I reviewed the CI log for the first time and just noticed that there's also a kernel warning/trace:~~

```
machine # [   26.546909] ------------[ cut here ]------------
machine # [   26.548354] WARNING: CPU: 0 PID: 951 at kernel/dma/mapping.c:188 dma_map_sg_attrs+0x44/0x60
machine # [   26.550186] Modules linked in: crct10dif_ce joydev mousedev virtio_gpu virtio_dma_buf drm_kms_helper ip6table_nat uio_pdrv_genirq uio qemu_fw_cfg iptable_nat nf_nat xt_conntrack nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 libcrc32c ip6t_rpfilter ipt_rpfilter ip6table_raw iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG xt_tcpudp cfg80211 rfkill 8021q garp mrp ip6table_filter ip6_tables sch_fq_codel iptable_filter tap macvlan bridge drm stp llc fuse ip_tables x_tables overlay dm_mod virtio_rng rng_core
machine # [   26.560555] CPU: 0 PID: 951 Comm: sway Not tainted 5.10.45 #1-NixOS
machine # [   26.561887] Hardware name: linux,dummy-virt (DT)
machine # [   26.562888] pstate: 80000005 (Nzcv daif -PAN -UAO -TCO BTYPE=--)
machine # [   26.564238] pc : dma_map_sg_attrs+0x44/0x60
machine # [   26.565190] lr : drm_gem_map_dma_buf+0x60/0xd8 [drm]
machine # [   26.566284] sp : ffff80001047bb70
machine # [   26.567010] x29: ffff80001047bb70 x28: ffff80001047bd78
machine # [   26.568211] x27: 000000000000000c x26: ffff7395c219b200
machine # [   26.569367] x25: ffff7395c9163dd8 x24: 00000000c2369000
machine # [   26.570511] x23: ffff7395c219b328 x22: ffff7395d1e58980
machine # [   26.571682] x21: 0000000000000000 x20: ffff7395d1e58980
machine # [   26.572829] x19: ffff7395d1e58780 x18: 0000000000000000
machine # [   26.573971] x17: 0000000000000000 x16: ffffb0786f3433e8
machine # [   26.575131] x15: ffffffce55e00000 x14: 0000000000176000
machine # [   26.576297] x13: 0000000000000000 x12: 000000000000001a
machine # [   26.577465] x11: 0000000000000189 x10: 000000000000001a
machine # [   26.578637] x9 : ffffb0785a90dd18 x8 : ffff7395cb78eb40
machine # [   26.579826] x7 : 0000000000177000 x6 : 0000000000000000
machine # [   26.580978] x5 : ffffffce57310000 x4 : 0000000000000020
machine # [   26.582156] x3 : 0000000000000000 x2 : 000000000000001a
machine # [   26.583327] x1 : ffff7395cb78e800 x0 : ffff7395c3a44410
machine # [   26.584517] Call trace:
machine # [   26.585067]  dma_map_sg_attrs+0x44/0x60
machine # [   26.585920]  dma_buf_map_attachment+0x9c/0x110
machine # [   26.586941]  drm_gem_prime_import_dev+0xec/0x1b0 [drm]
machine # [   26.588142]  drm_gem_prime_import+0x1c/0x28 [drm]
machine # [   26.589198]  virtgpu_gem_prime_import+0x34/0xa8 [virtio_gpu]
machine # [   26.590463]  drm_gem_prime_fd_to_handle+0xd4/0x228 [drm]
machine # [   26.591665]  drm_prime_fd_to_handle_ioctl+0x30/0x48 [drm]
machine # [   26.592898]  drm_ioctl_kernel+0xc8/0x118 [drm]
machine # [   26.593918]  drm_ioctl+0x224/0x480 [drm]
machine # [   26.594811]  __arm64_sys_ioctl+0xb0/0xf8
machine # [   26.595710]  el0_svc_common.constprop.0+0x80/0x1a8
machine # [   26.596757]  do_el0_svc+0x2c/0x98
machine # [   26.597483]  el0_svc+0x20/0x30
machine # [   26.598159]  el0_sync_handler+0xb0/0xb8
machine # [   26.599009]  el0_sync+0x180/0x1c0
machine # [   26.599753] ---[ end trace d51dfe505360de37 ]---
```

~~I suppose that could be the cause (drm+virtgpu). I'm not sure why `waiting for alice@machine to appear on screen` succeeds but maybe it's some very strange visual glitch or it somehow shows the Linux virtual console again without Sway crashing.~~

Nvm, I just noticed that this already happens on `nixos-unstable` where the test still succeeds: https://hydra.nixos.org/build/146827636

Ideally this only affects the VM test which already has to use `-vga none -device virtio-gpu-pci` for QEMU and `WLR_RENDERER_ALLOW_SOFTWARE=1` for wlroots (and even then it only barely works as you've already noticed with the segfault).

I hope that I can have a closer look at that soon but currently I do unfortunately lack the time for it.

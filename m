From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: occasional ethernet hangs
Date: Thu, 08 Oct 2020 18:45:16 +0000
Message-ID: <94763.c705754691@nixpkgs.nixlore.dev>
In-Reply-To: <94763@nixpkgs.nixlore.dev>
References: <94763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94763#issuecomment-705754691
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountering this as well since the last couple of weeks. I'll try upgrading to 20.09 beta and see if the issue still appears there. Here's another trace:

```
[42543.359082] ------------[ cut here ]------------
[42543.359139] NETDEV WATCHDOG: eth0 (lan78xx): transmit queue 0 timed out
[42543.359239] WARNING: CPU: 0 PID: 0 at net/sched/sch_generic.c:447 dev_watchdog+0x384/0x390
[42543.359245] Modules linked in: wireguard(E) ip6_udp_tunnel udp_tunnel bcm2835_v4l2(C) videobuf2_vmalloc videobuf2_memops videobuf2_v4l2 videobuf2_common videodev mc raspberrypi_cpufreq snd_bcm2835(C) vc4 btsdio cec drm_kms_helper brcmf>
[42543.359353] CPU: 0 PID: 0 Comm: swapper/0 Tainted: G         C  E     5.4.69 #1-NixOS
[42543.359355] Hardware name: Raspberry Pi 3 Model B+ (DT)
[42543.359359] pstate: 20000005 (nzCv daif -PAN -UAO)
[42543.359363] pc : dev_watchdog+0x384/0x390
[42543.359366] lr : dev_watchdog+0x384/0x390
[42543.359368] sp : ffff800010003d50
[42543.359370] x29: ffff800010003d50 x28: 0000000000000140
[42543.359374] x27: 00000000ffffffff x26: ffff8000119dd018
[42543.359377] x25: 0000000000000000 x24: 0000000000000000
[42543.359381] x23: 0000000000000001 x22: ffff0000339e5000
[42543.359387] x21: ffff0000339e5478 x20: ffff800012017000
[42543.359390] x19: 0000000000000000 x18: 0000000000000000
[42543.359393] x17: 0000000000000000 x16: 3f3122b70a080101
[42543.359397] x15: ffff800012024480 x14: ffffffffffffffff
[42543.359400] x13: 0000000000000000 x12: ffff8000122fe000
[42543.359404] x11: ffff800012042000 x10: 0000000000000000
[42543.359407] x9 : 0000000000000004 x8 : 0000000000000150
[42543.359410] x7 : 0000000000000001 x6 : 0000000000000030
[42543.359413] x5 : ffff800010003ab0 x4 : 0000000000000001
[42543.359416] x3 : ffff800010ff57d0 x2 : 0000000000000180
[42543.359420] x1 : 991d43081b536000 x0 : 0000000000000000
[42543.359423] Call trace:
[42543.359429]  dev_watchdog+0x384/0x390
[42543.359445]  call_timer_fn+0x3c/0x178
[42543.359449]  __run_timers.part.0+0x29c/0x348
[42543.359452]  run_timer_softirq+0x40/0x78
[42543.359457]  __do_softirq+0x138/0x35c
[42543.359462]  irq_exit+0xc0/0xe0
[42543.359466]  __handle_domain_irq+0x70/0xc0
[42543.359469]  bcm2836_arm_irqchip_handle_irq+0x74/0xe8
[42543.359472]  el1_irq+0xb8/0x140
[42543.359477]  arch_cpu_idle+0x3c/0x1c8
[42543.359483]  default_idle_call+0x20/0x5c
[42543.359488]  do_idle+0x208/0x288
[42543.359492]  cpu_startup_entry+0x28/0xb0
[42543.359497]  rest_init+0xc4/0xd0
[42543.359503]  arch_call_rest_init+0x14/0x1c
[42543.359506]  start_kernel+0x470/0x4a4
[42543.359509] ---[ end trace a505bdf1a274f272 ]---
```

System info:

```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.69, NixOS, 20.03.3101.0d0660fde3b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3101.0d0660fde3b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

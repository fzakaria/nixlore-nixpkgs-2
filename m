From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry PI 3: occasional ethernet hangs
Date: Thu, 06 Aug 2020 01:28:00 +0000
Message-ID: <94763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94763
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
About once per month, my raspberry pi 3 running kernel 5.4.50 falls off the network when its ethernet driver seemingly hangs.

**To Reproduce**
Steps to reproduce the behavior:
1. Run 5.4.50 on a raspberry pi 3 for a month, maybe two months, using wired ethernet networking
2. Wait for it to fail
3. look at the call trace

```
kernel: ------------[ cut here ]------------
kernel: NETDEV WATCHDOG: eth0 (smsc95xx): transmit queue 0 timed out
kernel: WARNING: CPU: 0 PID: 5933 at net/sched/sch_generic.c:447 dev_watchdog+0x384/0x390
kernel: Modules linked in: xt_MASQUERADE nf_conntrack_netlink nfnetlink xfrm_user xfrm_algo xt_addrtype br_netfilter overlay 8021q garp mrp bcm2835_v4l2(C) videobuf2_vmalloc videobuf2_memops videobuf2_v4l2 videobuf2_common videodev mc snd_bcm2835(C) raspberrypi_cpufreq vc4 brcmfmac cec drm_kms_helper brcmutil hci_uart btbcm drm cfg80211 bluetooth smsc95xx cp210x usbserial usbnet uas raspberrypi_hwmon clk_raspberrypi ecdh_generic pwm_bcm2835 rfkill bcm2835_thermal vchiq(C) i2c_bcm2835 ecc bcm2835_rng bcm2835_dma rng_core crct10dif_ce uio_pdrv_genirq uio xt_comment ip6table_nat iptable_nat nf_nat xt_conntrack nf_conntrack nf_defrag_ipv4 libcrc32c ip6t_rpfilter ipt_rpfilter ip6table_raw iptable_raw xt_pkttype nf_log_ipv6 nf_log_ipv4 nf_log_common xt_LOG xt_tcpudp ip6table_filter ip6_tables iptable_filter sch_fq_codel tap macvlan bridge stp llc ip_tables x_tables ipv6 nf_defrag_ipv6 dm_mod
kernel: CPU: 0 PID: 5933 Comm: python3 Tainted: G        WC        5.4.50 #1-NixOS
kernel: Hardware name: Raspberry Pi 3 Model B (DT)
kernel: pstate: 40000005 (nZcv daif -PAN -UAO)
kernel: pc : dev_watchdog+0x384/0x390
kernel: lr : dev_watchdog+0x384/0x390
kernel: sp : ffff800010003d50
kernel: x29: ffff800010003d50 x28: 0000000000000140 
kernel: x27: 00000000ffffffff x26: ffff8000119e3018 
kernel: x25: 0000000000000000 x24: 0000000000000000 
kernel: x23: 0000000000000001 x22: ffff000033155000 
kernel: x21: ffff000033155478 x20: ffff800012017000 
kernel: x19: 0000000000000000 x18: 0000000000000000 
kernel: x17: 0000000000000000 x16: 0000000000000000 
kernel: x15: ffff0000323c6800 x14: ffffffffffffffff 
kernel: x13: 000000000001c7c0 x12: ffff8000122fd000 
kernel: x11: ffff800012042000 x10: 0000000000000000 
kernel: x9 : 0000000000000004 x8 : 00000000000004e0 
kernel: x7 : 0000000000000001 x6 : 0000000000000001 
kernel: x5 : ffff000038380288 x4 : 0000000000000001 
kernel: x3 : ffff000038380288 x2 : 0000000000000007 
kernel: x1 : 5d48ea4df7d3e800 x0 : 0000000000000000 
kernel: Call trace:
kernel:  dev_watchdog+0x384/0x390
kernel:  call_timer_fn+0x3c/0x178
kernel:  __run_timers.part.0+0x29c/0x348
kernel:  run_timer_softirq+0x40/0x78
kernel:  __do_softirq+0x138/0x334
kernel:  irq_exit+0xc0/0xe0
kernel:  __handle_domain_irq+0x70/0xc0
kernel:  bcm2836_arm_irqchip_handle_irq+0x74/0xd8
kernel:  el0_irq_naked+0x4c/0x54
kernel: ---[ end trace 2847cdab3c558078 ]---
```
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.03.2685.977000f149b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2685.977000f149b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94763

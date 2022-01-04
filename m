From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: bump default 5.10 -> 5.15
Date: Tue, 04 Jan 2022 18:03:56 +0000
Message-ID: <152505.c1005049314@nixpkgs.nixlore.dev>
In-Reply-To: <152505@nixpkgs.nixlore.dev>
References: <152505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005049314
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This _probably_ broke the `nfs3.simple` test, therefore blocking the `unstable-small` channel. Maybe.
It's something between 34404257503285eff8c24caee1b0724159c1507b and 63980ec2c90fbe3c70e2960b6bc7318a456093b1.

build log:
```
Machine state will be reset. To keep it, pass --keep-vm-state
start all VLans
start vlan
running vlan (pid 7)
start vlan
running vlan (pid 8)
start vlan
running vlan (pid 9)
(finished: start all VLans, in 0.01 seconds)
run the VM test script
additionally exposed symbols:
    client1, client2, server,
    vlan1, vlan1, vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, Machine
server: waiting for unit nfs-server
server: waiting for the VM to finish booting
server: starting vm
server # Formatting '/build/vm-state-server/server.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
server: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.00 seconds)
server: QEMU running (pid 10)
server # cSeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)
server # 
server # 
server # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF8EDE0+3FEEEDE0 CA00
server # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
server # 
server # 
server # 
server # 
server # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF8EDE0 3FEEEDE0 CB00
server # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
server # 
server # 
server # Booting from ROM...
server # Probing EDD (edd=off to disable)... ock[    0.000000] Linux version 5.15.12 (nixbld@localhost) (gcc (GCC) 10.3.0, GNU ld (GNU Binutils) 2.35.2) #1-NixOS SMP Wed Dec 29 11:29:03 UTC 2021
server # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/rixjg4p00py697rak2fy5jy6jf80pbhz-nixos-system-server-22.05pre-git/init regInfo=/nix/store/y5rzid7nnn5dqlg5w65n2hwhvwaf3ckk-closure-info/registration console=ttyS0
server # [    0.000000] x86/fpu: x87 FPU will use FXSAVE
server # [    0.000000] signal: max sigframe size: 1440
server # [    0.000000] BIOS-provided physical RAM map:
server # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
server # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
server # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
server # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
server # [    0.000000] NX (Execute Disable) protection: active
server # [    0.000000] SMBIOS 2.8 present.
server # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
server # [    0.000000] Hypervisor detected: KVM
server # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
server # [    0.000000] kvm-clock: cpu 0, msr 28582001, primary cpu clock
server # [    0.000001] kvm-clock: using sched offset of 303684863 cycles
server # [    0.000002] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
server # [    0.000005] tsc: Detected 3593.248 MHz processor
server # [    0.000770] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
server # [    0.000811] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
server # [    0.002947] found SMP MP-table at [mem 0x000f5a60-0x000f5a6f]
server # [    0.003031] RAMDISK: [mem 0x3ead0000-0x3ffcffff]
server # [    0.003037] ACPI: Early table checksum verification disabled
server # [    0.003040] ACPI: RSDP 0x00000000000F5880 000014 (v00 BOCHS )
server # [    0.003047] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003052] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003057] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003060] ACPI: FACS 0x000000003FFE0000 000040
server # [    0.003063] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003066] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003069] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
server # [    0.003072] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b]
server # [    0.003074] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7]
server # [    0.003075] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
server # [    0.003076] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3]
server # [    0.003077] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b]
server # [    0.003081] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943]
server # [    0.003413] No NUMA configuration found
server # [    0.003416] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
server # [    0.003420] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff]
server # [    0.003440] Zone ranges:
server # [    0.003440]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
server # [    0.003443]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
server # [    0.003444]   Normal   empty
server # [    0.003446]   Device   empty
server # [    0.003447] Movable zone start for each node
server # [    0.003448] Early memory node ranges
server # [    0.003449]   node   0: [mem 0x0000000000001000-0x000000000009efff]
server # [    0.003450]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
server # [    0.003452] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
server # [    0.003674] On node 0, zone DMA: 1 pages in unavailable ranges
server # [    0.003695] On node 0, zone DMA: 97 pages in unavailable ranges
server # [    0.006346] On node 0, zone DMA32: 37 pages in unavailable ranges
server # [    0.007063] ACPI: PM-Timer IO Port: 0x608
server # [    0.007073] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
server # [    0.007096] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
server # [    0.007099] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
server # [    0.007101] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
server # [    0.007103] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
server # [    0.007104] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
server # [    0.007106] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
server # [    0.007109] ACPI: Using ACPI (MADT) for SMP configuration information
server # [    0.007110] ACPI: HPET id: 0x8086a201 base: 0xfed00000
server # [    0.007118] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
server # [    0.007136] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
server # [    0.007138] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
server # [    0.007140] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
server # [    0.007141] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
server # [    0.007143] [mem 0x40000000-0xfeffbfff] available for PCI devices
server # [    0.007144] Booting paravirtualized kernel on KVM
server # [    0.007147] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
server # [    0.010518] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
server # [    0.010807] percpu: Embedded 55 pages/cpu s186456 r8192 d30632 u2097152
server # [    0.010833] kvm-guest: stealtime: cpu 0, msr 3d81c080
server # [    0.010836] kvm-guest: PV spinlocks disabled, no host support
server # [    0.010839] Built 1 zonelists, mobility grouping on.  Total pages: 257755
server # [    0.010841] Policy zone: DMA32
server # [    0.010842] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/rixjg4p00py697rak2fy5jy6jf80pbhz-nixos-system-server-22.05pre-git/init regInfo=/nix/store/y5rzid7nnn5dqlg5w65n2hwhvwaf3ckk-closure-info/registration console=ttyS0
server # [    0.010901] Unknown kernel command line parameters "regInfo=/nix/store/y5rzid7nnn5dqlg5w65n2hwhvwaf3ckk-closure-info/registration", will be passed to user space.
server # [    0.010921] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
server # [    0.010962] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
server # [    0.010984] mem auto-init: stack:off, heap alloc:off, heap free:off
server # [    0.013144] Memory: 974596K/1048036K available (12295K kernel code, 2264K rwdata, 6216K rodata, 1760K init, 2684K bss, 73180K reserved, 0K cma-reserved)
server # [    0.013191] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
server # [    0.013199] ftrace: allocating 34890 entries in 137 pages
server # [    0.023015] ftrace: allocated 137 pages with 3 groups
server # [    0.023271] rcu: Hierarchical RCU implementation.
server # [    0.023272] rcu:    RCU event tracing is enabled.
server # [    0.023272] rcu:    RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
server # [    0.023274]         Trampoline variant of Tasks RCU enabled.
server # [    0.023275]         Rude variant of Tasks RCU enabled.
server # [    0.023275]         Tracing variant of Tasks RCU enabled.
server # [    0.023276] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
server # [    0.023277] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
server # [    0.025894] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
server # [    0.026082] random: get_random_bytes called from start_kernel+0x4b0/0x680 with crng_init=0
server # [    0.030189] Console: colour VGA+ 80x25
server # [    0.153125] printk: console [ttyS0] enabled
server # [    0.153944] ACPI: Core revision 20210730
server # [    0.154868] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
server # [    0.156716] APIC: Switch to symmetric I/O mode setup
server # [    0.157816] x2apic enabled
server # [    0.158487] Switched APIC routing to physical x2apic.
server # [    0.160446] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
server # [    0.161675] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
server # [    0.163488] Calibrating delay loop (skipped) preset value.. 7186.49 BogoMIPS (lpj=3593248)
server # [    0.164486] pid_max: default: 32768 minimum: 301
server # [    0.165510] LSM: Security Framework initializing
server # [    0.166494] Yama: becoming mindful.
server # [    0.167066] SELinux:  Initializing.
server # [    0.167502] LSM support for eBPF active
server # [    0.168220] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
server # [    0.168488] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
server # [    0.170618] process: using AMD E400 aware idle routine
server # [    0.171390] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
server # [    0.171487] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
server # [    0.172490] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
server # [    0.173487] Spectre V2 : Mitigation: Full AMD retpoline
server # [    0.174486] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
server # [    0.181382] Freeing SMP alternatives memory: 32K
server # [    0.284341] smpboot: CPU0: AMD QEMU Virtual CPU version 2.5+ (family: 0xf, model: 0x6b, stepping: 0x1)
server # [    0.284626] Performance Events: AMD PMU driver.
server # [    0.285488] ... version:                0
server # [    0.286485] ... bit width:              48
server # [    0.287485] ... generic registers:      4
server # [    0.288240] ... value mask:             0000ffffffffffff
server # [    0.288486] ... max period:             00007fffffffffff
server # [    0.289487] ... fixed-purpose events:   0
server # [    0.290486] ... event mask:             000000000000000f
server # [    0.291593] rcu: Hierarchical SRCU implementation.
server # [    0.293494] smp: Bringing up secondary CPUs ...
server # [    0.294364] smp: Brought up 1 node, 1 CPU
server # [    0.294487] smpboot: Max logical packages: 1
server # [    0.295486] smpboot: Total of 1 processors activated (7186.49 BogoMIPS)
server # [    0.297647] devtmpfs: initialized
server # [    0.298336] x86/mm: Memory block size: 128MB
server # [    0.298687] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
server # [    0.299488] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
server # [    0.300532] pinctrl core: initialized pinctrl subsystem
server # [    0.301678] NET: Registered PF_NETLINK/PF_ROUTE protocol family
server # [    0.302550] audit: initializing netlink subsys (disabled)
server # [    0.303586] thermal_sys: Registered thermal governor 'bang_bang'
server # [    0.303588] thermal_sys: Registered thermal governor 'step_wise'
server # [    0.304487] thermal_sys: Registered thermal governor 'user_space'
server # [    0.305491] cpuidle: using governor menu
server # [    0.307539] audit: type=2000 audit(1641234666.955:1): state=initialized audit_enabled=0 res=1
server # [    0.308522] ACPI: bus type PCI registered
server # [    0.309486] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
server # [    0.310625] PCI: Using configuration type 1 for base access
server # [    0.313071] Kprobes globally optimized
server # [    0.313587] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
server # [    0.315714] ACPI: Added _OSI(Module Device)
server # [    0.316488] ACPI: Added _OSI(Processor Device)
server # [    0.317351] ACPI: Added _OSI(3.0 _SCP Extensions)
server # [    0.317487] ACPI: Added _OSI(Processor Aggregator Device)
server # [    0.318492] ACPI: Added _OSI(Linux-Dell-Video)
server # [    0.319500] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
server # [    0.320505] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)
server # [    0.322779] ACPI: 1 ACPI AML tables successfully acquired and loaded
server # [    0.324644] ACPI: Interpreter enabled
server # [    0.325498] ACPI: PM: (supports S0 S3 S4 S5)
server # [    0.326486] ACPI: Using IOAPIC for interrupt routing
server # [    0.327500] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
server # [    0.329546] ACPI: Enabled 2 GPEs in block 00 to 0F
server # [    0.332234] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
server # [    0.332490] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
server # [    0.333495] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
server # [    0.334593] acpiphp: Slot [3] registered
server # [    0.335514] acpiphp: Slot [4] registered
server # [    0.336514] acpiphp: Slot [5] registered
server # [    0.337510] acpiphp: Slot [6] registered
server # [    0.338273] acpiphp: Slot [7] registered
server # [    0.338510] acpiphp: Slot [8] registered
server # [    0.339511] acpiphp: Slot [9] registered
server # [    0.340509] acpiphp: Slot [10] registered
server # [    0.341512] acpiphp: Slot [11] registered
server # [    0.342498] acpiphp: Slot [12] registered
server # [    0.343369] acpiphp: Slot [13] registered
server # [    0.343510] acpiphp: Slot [14] registered
server # [    0.344511] acpiphp: Slot [15] registered
server # [    0.345510] acpiphp: Slot [16] registered
server # [    0.346510] acpiphp: Slot [17] registered
server # [    0.347303] acpiphp: Slot [18] registered
server # [    0.347509] acpiphp: Slot [19] registered
server # [    0.348510] acpiphp: Slot [20] registered
server # [    0.349518] acpiphp: Slot [21] registered
server # [    0.350511] acpiphp: Slot [22] registered
server # [    0.351316] acpiphp: Slot [23] registered
server # [    0.351510] acpiphp: Slot [24] registered
server # [    0.352511] acpiphp: Slot [25] registered
server # [    0.353512] acpiphp: Slot [26] registered
server # [    0.354512] acpiphp: Slot [27] registered
server # [    0.355511] acpiphp: Slot [28] registered
server # [    0.356513] acpiphp: Slot [29] registered
server # [    0.357510] acpiphp: Slot [30] registered
server # [    0.358513] acpiphp: Slot [31] registered
server # [    0.359502] PCI host bridge to bus 0000:00
server # [    0.360488] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
server # [    0.361486] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
server # [    0.362486] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
server # [    0.363486] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
server # [    0.364488] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
server # [    0.365487] pci_bus 0000:00: root bus resource [bus 00-ff]
server # [    0.366599] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
server # [    0.369560] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
server # [    0.371926] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
server # [    0.376487] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
server # [    0.378792] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
server # [    0.379486] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
server # [    0.380486] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
server # [    0.381486] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
server # [    0.383714] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
server # [    0.388903] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
server # [    0.392205] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
server # [    0.393200] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
server # [    0.393501] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
server # [    0.395752] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
server # [    0.398030] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
server # [    0.401488] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
server # [    0.407490] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
server # [    0.410024] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
server # [    0.412102] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
server # [    0.414095] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
server # [    0.418489] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
server # [    0.421103] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
server # [    0.423863] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
server # [    0.425487] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
server # [    0.430920] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
server # [    0.434201] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
server # [    0.436488] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
server # [    0.439488] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
server # [    0.444489] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
server # [    0.449966] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
server # [    0.452486] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
server # [    0.455088] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
server # [    0.460132] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
server # [    0.463389] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
server # [    0.464487] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
server # [    0.466489] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
server # [    0.471024] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
server # [    0.474419] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
server # [    0.476209] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
server # [    0.478487] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
server # [    0.483487] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
server # [    0.486862] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
server # [    0.488910] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
server # [    0.490486] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
server # [    0.494487] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
server # [    0.497487] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
server # [    0.499772] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
server # [    0.502016] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
server # [    0.504791] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
server # [    0.507617] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
server # [    0.509866] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
server # [    0.512012] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
server # [    0.516487] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
server # [    0.519921] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
server # [    0.521817] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
server # [    0.525487] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
server # [    0.530061] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
server # [    0.530613] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
server # [    0.531591] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
server # [    0.532590] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
server # [    0.533563] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
server # [    0.534629] iommu: Default domain type: Translated
server # [    0.535486] iommu: DMA domain TLB invalidation policy: lazy mode
server # [    0.536543] pci 0000:00:02.0: vgaarb: setting as boot VGA device
server # [    0.537484] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
server # [    0.537493] pci 0000:00:02.0: vgaarb: bridge control possible
server # [    0.538489] vgaarb: loaded
server # [    0.539789] NetLabel: Initializing
server # [    0.540486] NetLabel:  domain hash size = 128
server # [    0.541486] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
server # [    0.542501] NetLabel:  unlabeled traffic allowed by default
server # [    0.543486] PCI: Using ACPI for IRQ routing
server # [    0.544849] hpet: 3 channels of 0 reserved for per-cpu timers
server # [    0.545497] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
server # [    0.546486] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
server # [    0.551529] clocksource: Switched to clocksource kvm-clock
server # [    0.557915] VFS: Disk quotas dquot_6.6.0
server # [    0.558750] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
server # [    0.560034] pnp: PnP ACPI init
server # [    0.560878] pnp: PnP ACPI: found 6 devices
server # [    0.569236] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
server # [    0.570798] NET: Registered PF_INET protocol family
server # [    0.571594] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
server # [    0.573224] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
server # [    0.574810] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
server # [    0.576219] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)
server # [    0.577591] TCP: Hash tables configured (established 8192 bind 8192)
server # [    0.578980] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
server # [    0.580459] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
server # [    0.581614] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
server # [    0.583654] NET: Registered PF_UNIX/PF_LOCAL protocol family
server # [    0.584783] NET: Registered PF_XDP protocol family
server # [    0.585708] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
server # [    0.586839] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
server # [    0.588252] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
server # [    0.589477] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
server # [    0.590753] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
server # [    0.591987] pci 0000:00:01.0: PIIX3: Enabling Passive Release
server # [    0.593077] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
server # [    0.594441] pci 0000:00:01.0: Activating ISA DMA hang workarounds
server # [    0.609158] ACPI: \_SB_.LNKD: Enabled at IRQ 11
server # [    0.624062] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x710 took 27818 usecs
server # [    0.626212] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
server # [    0.628072] PCI: CLS 0 bytes, default 64
server # [    0.628976] Trying to unpack rootfs image as initramfs...
server # [    0.632538] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
server # [    0.640787] Initialise system trusted keyrings
server # [    0.648531] workingset: timestamp_bits=40 max_order=18 bucket_order=0
server # [    0.651433] zbud: loaded
server # [    0.652165] Key type asymmetric registered
server # [    0.653035] Asymmetric key parser 'x509' registered
server # [    0.656542] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
server # [    0.664903] io scheduler mq-deadline registered
server # [    0.666084] io scheduler kyber registered
server # [    0.667457] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
server # [    0.672773] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
server # [    0.677071] drop_monitor: Initializing network drop monitor service
server # [    0.682018] NET: Registered PF_INET6 protocol family
server # [    0.820344] Freeing initrd memory: 21504K
server # [    0.822287] Segment Routing with IPv6
server # [    0.823407] In-situ OAM (IOAM) with IPv6
server # [    0.824701] IPI shorthand broadcast: enabled
server # [    0.826061] sched_clock: Marking stable (692616640, 133419600)->(892206445, -66170205)
server # [    0.827481] registered taskstats version 1
server # [    0.828628] Loading compiled-in X.509 certificates
server # [    0.829551] zswap: loaded using pool lzo/zbud
server # [    0.830318] Key type ._fscrypt registered
server # [    0.830973] Key type .fscrypt registered
server # [    0.831655] Key type fscrypt-provisioning registered
server # [    0.834619] Freeing unused kernel image (initmem) memory: 1760K
server # [    0.836506] Write protecting the kernel read-only data: 22528k
server # [    0.838210] Freeing unused kernel image (text/rodata gap) memory: 2040K
server # [    0.839676] Freeing unused kernel image (rodata/data gap) memory: 1976K
server # [    0.841138] Run /init as init process
server # 
server # <<< NixOS Stage 1 >>>
server # 
server # loading module virtio_balloon...
server # loading module virtio_console...
server # loading module virtio_rng...
server # loading module dm_mod...
server # [    0.889612] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
server # running udev...
server # Starting version 249.5
server # [    0.926339] rtc_cmos 00:05: RTC can wake from S4
server # [    0.942516] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
server # [    0.953562] rtc_cmos 00:05: registered as rtc0
server # [    0.956521] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
server # [    0.964166] serio: i8042 KBD port at 0x60,0x64 irq 1
server # [    0.972503] serio: i8042 AUX port at 0x60,0x64 irq 12
server # [    0.987189] SCSI subsystem initialized
server # [    1.003011] ACPI: bus type USB registered
server # [    1.006535] usbcore: registered new interface driver usbfs
server # [    1.011087] ACPI: \_SB_.LNKC: Enabled at IRQ 10
server # [    1.011900] usbcore: registered new interface driver hub
server # [    1.012997] usbcore: registered new device driver usb
server # [    1.034684] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
server # [    1.048594] uhci_hcd: USB Universal Host Controller Interface driver
server # [    1.052537] scsi host0: ata_piix
server # [    1.058537] scsi host1: ata_piix
server # [    1.059398] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
server # [    1.061148] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
server # [    1.087821] uhci_hcd 0000:00:01.2: UHCI Host Controller
server # [    1.090559] random: fast init done
server # [    1.091225] random: crng init done
server # [    1.095511] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
server # [    1.099527] uhci_hcd 0000:00:01.2: detected 2 ports
server # [    1.104604] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100
server # [    1.107610] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15
server # [    1.109329] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
server # [    1.111123] usb usb1: Product: UHCI Host Controller
server # [    1.112347] usb usb1: Manufacturer: Linux 5.15.12 uhci_hcd
server # [    1.113338] usb usb1: SerialNumber: 0000:00:01.2
server # [    1.121950] ACPI: \_SB_.LNKA: Enabled at IRQ 10
server # [    1.127591] hub 1-0:1.0: USB hub found
server # [    1.134514] hub 1-0:1.0: 2 ports detected
server # [    1.149731] ACPI: \_SB_.LNKB: Enabled at IRQ 11
server # [    1.216388] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
server # [    1.218483] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
server # [    1.271467] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
server # [    1.291965] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
server # [    1.294063] 9pnet: Installing 9P2000 support
server # [    1.325027] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
server # [    1.326197] cdrom: Uniform CD-ROM driver Revision: 3.20
server # [    1.361504] usb 1-1: new full-speed USB device number 2 using uhci_hcd
server # [    1.530294] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
server # [    1.531671] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
server # [    1.532933] usb 1-1: Product: QEMU USB Tablet
server # [    1.533707] usb 1-1: Manufacturer: QEMU
server # [    1.534411] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
server # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
server # %G[    1.545979] hid: raw HID events driver (C) Jiri Kosina
server # starting device mapper and LVM...
server # [    1.555235] usbcore: registered new interface driver usbhid
server # [    1.556245] usbhid: USB HID core driver
server # [    1.557979] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
server # [    1.560562] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
server # [    1.563084] clocksource: Switched to clocksource acpi_pm
server # mke2fs 1.46.4 (18-Aug-2021)
server # Discarding device blocks:      0/262144             done
server # Creating filesystem with 262144 4k blocks and 65536 inodes
server # Filesystem UUID: 07abc932-e5ab-4867-b4f9-f47f85e16e69
server # Superblock backups stored on blocks:
server #        32768, 98304, 163840, 229376
server # 
server # Allocating group tables: 0/8   done
server # Writing inode tables: 0/8   done
server # Creating journal (8192 blocks): done
server # Writing superblocks and filesystem accounting information: 0/8   done
server # 
server # checking /dev/vda...
server # fsck (busybox 1.34.1)
server # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
server # /dev/vda: clean, 11/65536 files, 12955/262144 blocks
server # mounting /dev/vda on /...
server # [    1.721974] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.
server # mounting nix-store on /nix/.ro-store...
server # [    1.737367] FS-Cache: Loaded
server # [    1.740967] 9p: Installing v9fs 9p2000 file system support
server # [    1.741989] FS-Cache: Netfs '9p' registered for caching
server # mounting tmpfs on /nix/.rw-store...
server # mounting shared on /tmp/shared...
server # mounting xchg on /tmp/xchg...
server # mounting overlay filesystem on /nix/store...
server # 
server # <<< NixOS Stage 2 >>>
server # 
server # [    1.923974] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
server # [    1.927561] booting system configuration /nix/store/rixjg4p00py697rak2fy5jy6jf80pbhz-nixos-system-server-22.05pre-git
server # running activation script...
server # setting up /etc...
server # starting systemd...
server # [    4.980701] systemd[1]: Inserted module 'autofs4'
server # [    5.020141] systemd[1]: systemd 249.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
server # [    5.024965] systemd[1]: Detected virtualization kvm.
server # [    5.025803] systemd[1]: Detected architecture x86-64.
server # [    5.030766] systemd[1]: Initializing machine ID from random generator.
server # [    5.394009] systemd-fstab-generator[448]: Checking was requested for "nix-store", but it is not a device.
server # [    5.400054] systemd-fstab-generator[448]: Checking was requested for "shared", but it is not a device.
server # [    5.403343] systemd-fstab-generator[448]: Checking was requested for "xchg", but it is not a device.
server # [    6.207877] systemd[1]: Queued start job for default target Multi-User System.
server # [    6.210642] systemd[1]: Created slice Slice /system/getty.
server # [    6.212157] systemd[1]: Created slice Slice /system/modprobe.
server # [    6.213714] systemd[1]: Created slice User and Session Slice.
server # [    6.214943] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
server # [    6.216529] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
server # [    6.217941] systemd[1]: Reached target Local Encrypted Volumes.
server # [    6.219001] systemd[1]: Reached target Containers.
server # [    6.219876] systemd[1]: Reached target Path Units.
server # [    6.220750] systemd[1]: Reached target Slice Units.
server # [    6.221657] systemd[1]: Reached target Swaps.
server # [    6.227374] systemd[1]: Listening on RPCbind Server Activation Socket.
server # [    6.228535] systemd[1]: Reached target RPC Port Mapper.
server # [    6.232178] systemd[1]: Listening on Process Core Dump Socket.
server # [    6.233734] systemd[1]: Listening on Journal Audit Socket.
server # [    6.234784] systemd[1]: Listening on Journal Socket (/dev/log).
server # [    6.235894] systemd[1]: Listening on Journal Socket.
server # [    6.238203] systemd[1]: Listening on udev Control Socket.
server # [    6.239341] systemd[1]: Listening on udev Kernel Socket.
server # [    6.240948] systemd[1]: Mounting Huge Pages File System...
server # [    6.242490] systemd[1]: Mounting POSIX Message Queue File System...
server # [    6.244215] systemd[1]: Mounting NFSD configuration filesystem...
server # [    6.246865] systemd[1]: Mounting Kernel Debug File System...
server # [    6.248087] systemd[1]: Condition check resulted in Kernel Module supporting RPCSEC_GSS being skipped.
server # [    6.254325] systemd[1]: Starting Create List of Static Device Nodes...
server # [    6.257842] systemd[1]: Starting Load Kernel Module configfs...
server # [    6.262275] systemd[1]: Starting Load Kernel Module drm...
server # [    6.267167] systemd[1]: Starting Load Kernel Module fuse...
server # [    6.271627] systemd[1]: Starting mount-pstore.service...
server # [    6.277870] systemd[1]: Starting RPC Bind...
server # [    6.280325] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
server # [    6.286289] systemd[1]: Starting Journal Service...
server # [    6.310885] systemd[1]: Starting Load Kernel Modules...
server # [    6.324198] fuse: init (API version 7.34)
server # [    6.332298] systemd[1]: Starting Remount Root and Kernel File Systems...
server # [    6.334754] Linux agpgart interface v0.103
server # [    6.349765] systemd[1]: Starting Coldplug All udev Devices...
server # [    6.391382] systemd[1]: Mounted Huge Pages File System.
server # [    6.408573] systemd[1]: Mounted POSIX Message Queue File System.
server # [    6.416472] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
server # [    6.423862] systemd[1]: Mounted Kernel Debug File System.
server # [    6.437650] systemd[1]: Finished Create List of Static Device Nodes.
server # [    6.447354] audit: type=1130 audit(1641234671.882:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.456825] systemd[1]: modprobe@configfs.service: Deactivated successfully.
server # [    6.464959] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
server # [    6.471573] systemd[1]: Finished Load Kernel Module configfs.
server # [    6.479591] audit: type=1130 audit(1641234671.915:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.486183] systemd[1]: modprobe@fuse.service: Deactivated successfully.
server # [    6.505542] audit: type=1131 audit(1641234671.921:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.511331] systemd[1]: Finished Load Kernel Module fuse.
server # [    6.517708] systemd[1]: Started RPC Bind.
server # [    6.524030] audit: type=1130 audit(1641234671.949:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.531807] RPC: Registered named UNIX socket transport module.
server # [    6.533315] RPC: Registered udp transport module.
server # [    6.534458] RPC: Registered tcp transport module.
server # [    6.535784] RPC: Registered tcp NFSv4.1 backchannel transport module.
server # [    6.539316] systemd[1]: modprobe@drm.service: Deactivated successfully.
server # [    6.545558] tun: Universal TUN/TAP device driver, 1.6
server # [    6.560601] systemd[1]: Finished Load Kernel Module drm.
server # [    6.564964] audit: type=1131 audit(1641234671.951:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.572291] loop: module loaded
server # [    6.583350] systemd[1]: Finished Remount Root and Kernel File Systems.
server # [    6.593505] systemd[1]: Finished Load Kernel Modules.
server # [    6.594742] audit: type=1130 audit(1641234671.956:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=rpcbind comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.607963] systemd[1]: Mounting FUSE Control File System...
server # [    6.611884] audit: type=1130 audit(1641234672.007:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.622836] systemd[1]: Mounting Kernel Configuration File System...
server # [    6.632590] audit: type=1131 audit(1641234672.009:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.650840] systemd[1]: Starting Load/Save Random Seed...
server # [    6.659938] audit: type=1130 audit(1641234672.023:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.668659] systemd[1]: Starting Apply Kernel Variables...
server # [    6.686890] audit: type=1130 audit(1641234672.037:11): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-modules-load comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
server # [    6.696980] systemd[1]: Starting Create Static Device Nodes in /dev...
server # [    6.747529] systemd[1]: Mounted FUSE Control File System.
server # [    6.757224] Installing knfsd (copyright (C) 1996 okir@monad.swb.de).
server # [    6.762763] systemd[1]: Mounted Kernel Configuration File System.
server # [    6.785827] systemd[1]: Finished Load/Save Random Seed.
server # [    6.791654] systemd[1]: Mounted NFSD configuration filesystem.
server # [    6.795150] systemd[1]: Started Journal Service.
server # [    6.673815] systemd-modules-load[472]: Inserted module 'bridge'
server # [    6.677620] systemd-modules-load[472]: Inserted module 'macvlan'
server # [    6.680762] systemd-modules-load[472]: Inserted module 'tap'
server # [    6.685623] systemd-modules-load[472]: Inserted module 'tun'
server # [    6.690251] systemd-modules-load[472]: Inserted module 'loop'
server # [    6.695201] systemd[1]: Finished Coldplug All udev Devices.
server # [    6.706763] systemd[1]: Finished Apply Kernel Variables.
server # [    6.719743] systemd[1]: Starting Flush Journal to Persistent Storage...
server # [    6.863950] systemd-journald[471]: Received client request to flush runtime journal.
server # [    6.790781] systemd[1]: Finished Create Static Device Nodes in /dev.
server # [    6.805525] systemd[1]: Reached target Preparation for Local File Systems.
server # [    6.809228] systemd[1]: Reached target Local File Systems.
server # [    6.813461] systemd[1]: Condition check resulted in RPC security service for NFS server being skipped.
server # [    6.816914] systemd[1]: Starting Rule-based Manager for Device Events and Files...
server # [    6.820976] systemd-udevd[494]: Network interface NamePolicy= disabled on kernel command line, ignoring.
server # [    6.824813] systemd[1]: Finished Flush Journal to Persistent Storage.
server # [    6.827910] systemd[1]: Starting Create Volatile Files and Directories...
server # [    6.893173] systemd[1]: Finished Create Volatile Files and Directories.
server # [    6.899743] systemd[1]: Mounting RPC Pipe File System...
server # [    6.902487] systemd[1]: Starting Rebuild Journal Catalog...
server # [    6.915914] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
server # [    6.936870] systemd[1]: Mounted RPC Pipe File System.
server # [    6.947535] systemd[1]: Reached target rpc_pipefs.target.
server # [    7.008020] systemd[1]: Starting NFSv4 ID-name mapping service...
server # [    7.016515] rpc.idmapd[515]: Setting log level to 0
server # [    7.022644] systemd[1]: Starting NFSv4 Client Tracking Daemon...
server # [    7.029400] systemd[1]: Condition check resulted in RPC security service for NFS client and server being skipped.
server # [    7.037834] systemd[1]: Reached target NFS client services.
server # [    7.045371] systemd[1]: Reached target Preparation for Remote File Systems.
server # [    7.049959] systemd[1]: Reached target Remote File Systems.
server # [    7.053724] systemd[1]: Started Rule-based Manager for Device Events and Files.
server # [    7.057430] systemd[1]: Started NFSv4 Client Tracking Daemon.
server # [    7.061885] systemd[1]: Finished Rebuild Journal Catalog.
server # [    7.074350] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
server # [    7.079107] systemd[1]: Started NFSv4 ID-name mapping service.
server # [    7.085900] systemd[1]: Starting Update is Completed...
server # [    7.091649] systemd[1]: Finished Update is Completed.
server # [    7.326871] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
server # [    7.329612] ACPI: button: Power Button [PWRF]
server # [    7.403333] parport_pc 00:03: reported by Plug and Play ACPI
server # [    7.404770] Floppy drive(s): fd0 is 2.88M AMI BIOS
server # [    7.420459] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
server # [    7.432569] FDC 0 is a S82078B
server # [    7.457892] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
server # [    7.335226] systemd-udevd[511]: Using default interface naming scheme 'v249'.
server # [    7.343615] systemd-udevd[507]: Using default interface naming scheme 'v249'.
server # [    7.532104] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
server # [    7.567657] mousedev: PS/2 mouse device common for all mice
server # [    7.591870] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
server # [    7.593782] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
server # [    7.521402] systemd[1]: Found device Virtio network device.
server # [    7.526651] systemd[1]: Found device /dev/ttyS0.
server # [    7.679834] powernow_k8: Power state transitions not supported
server # [    7.691167] EDAC MC: Ver: 3.0.0
server # [    7.699123] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
server # [    7.714891] Console: switching to colour dummy device 80x25
server # [    7.720314] [drm] Found bochs VGA, ID 0xb0c5.
server # [    7.721145] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
server # [    7.730580] [drm] Found EDID data blob.
server # [    7.733793] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
server # [    7.604352] systemd[1]: Found device /dev/hvc0.
server # [    7.757237] fbcon: bochs-drmdrmfb (fb0) is primary device
server # [    7.901823] ppdev: user-space parallel port driver
server # [    7.944181] Console: switching to colour frame buffer device 128x48
server # [    8.045075] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
server # [    8.437786] 4nfa84faaf8p2jp7rvjdzrlz1xx853zy-mount-pstore.sh[478]: Persistent Storage backend was not registered in time.
server # [    8.445236] systemd[1]: Finished mount-pstore.service.
server # [    8.447041] systemd[1]: Condition check resulted in Platform Persistent Storage Archival being skipped.
server # [    8.449017] systemd[1]: Reached target System Initialization.
server # [    8.451654] systemd[1]: Started Daily Cleanup of Temporary Directories.
server # [    8.460399] systemd[1]: Reached target Timer Units.
server # [    8.464510] systemd[1]: Listening on D-Bus System Message Bus Socket.
server # [    8.497536] systemd[1]: Listening on Nix Daemon Socket.
server # connecting to host...
server # [    8.655590] systemd[1]: Reached target Socket Units.
server # [    8.660747] rc3cl9rb7b0ixpn92cywg42dlcgqmq65-audit-disable[561]: No rules
server # [    8.751863] dhcpcd[560]: dhcpcd-9.4.1 starting
server # [    8.765230] systemd[1]: Reached target Basic System.
server # [    8.767685] dhcpcd[571]: dev: loaded udev
server # [    8.785864] systemd[1]: Starting Kernel Auditing...
server # [    8.792321] nscd[580]: 580 monitoring file `/etc/passwd` (1)
server # [    8.795230] systemd[1]: Started backdoor.service.
server # [    8.933918] 8021q: 802.1Q VLAN Support v1.8
server # [    8.806221] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.811928] systemd[1]: Starting DHCP Client...
server # [    8.814805] nscd[580]: 580 monitoring file `/etc/group` (3)
server # [    8.819536] systemd[1]: Starting Name Service Cache Daemon...
server # [    8.820827] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.825197] systemd[1]: Started Reset console on configuration changes.
server # [    8.831335] nscd[580]: 580 monitoring file `/etc/hosts` (4)
server # [    8.834825] systemd[1]: Starting resolvconf update...
server # [    8.837578] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.843642] systemd[1]: Finished Kernel Auditing.
server # [    8.848381] nscd[580]: 580 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
server # [    8.853107] nscd[580]: 580 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
server # [    8.857727] nscd[580]: 580 monitoring file `/etc/services` (5)
server # [    8.862187] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.867482] nscd[580]: 580 monitoring file `/etc/netgroup` (6)
server # [    8.871553] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.901449] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
server # [    8.918267] nscd[580]: 580 monitoring file `/etc/nsswitch.conf` (7)
server # [    8.923810] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.932605] nscd[580]: 580 monitoring file `/etc/nsswitch.conf` (7)
server # [    8.937374] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.954436] nscd[580]: 580 monitoring file `/etc/nsswitch.conf` (7)
server: connected to guest root shell
server # [    8.970869] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    8.983917] nscd[580]: 580 monitoring file `/etc/nsswitch.conf` (7)
server # [    8.998508] systemd[1]: Started Name Service Cache Daemon.
server # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
server # sh: no job control in this shell
server: (connecting took 9.51 seconds)
(finished: waiting for the VM to finish booting, in 9.65 seconds)
server # [    9.010398] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    9.023835] systemd[1]: Reached target Host and Network Name Lookups.
server # [    9.032731] nscd[580]: 580 monitoring file `/etc/nsswitch.conf` (7)
server # [    9.046170] systemd[1]: Reached target User and Group Name Lookups.
server # [    9.061373] nscd[580]: 580 monitoring directory `/etc` (2)
server # [    9.069423] systemd[1]: Starting User Login Management...
server # [    9.109607] systemd[1]: Stopping Name Service Cache Daemon...
server # [    9.123700] systemd[1]: nscd.service: Deactivated successfully.
server # [    9.135933] systemd[1]: Stopped Name Service Cache Daemon.
server # [    9.163800] systemd[1]: Starting Name Service Cache Daemon...
server # [    9.319735] cfg80211: Loading compiled-in X.509 certificates for regulatory database
server # [    9.218178] systemd[1]: Finished resolvconf update.
server # [    9.225173] systemd[1]: Reached target Preparation for Network.
server # [    9.232314] systemd[1]: Reached target All Network Interfaces (deprecated).
server # [    9.239342] systemd[1]: Starting Address configuration of eth1...
server # [    9.247194] nscd[638]: 638 monitoring file `/etc/passwd` (1)
server # [    9.253466] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.269760] nscd[638]: 638 monitoring file `/etc/group` (3)
server # [    9.272207] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.273392] nscd[638]: 638 monitoring file `/etc/hosts` (4)
server # [    9.281520] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.287291] nscd[638]: 638 monitoring file `/etc/resolv.conf` (5)
server # [    9.291286] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.293851] nscd[638]: 638 monitoring file `/etc/services` (6)
server # [    9.295993] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.299827] nscd[638]: 638 monitoring file `/etc/netgroup` (7)
server # [    9.304738] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.307386] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
server # [    9.310898] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.322768] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)[    9.458100] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
server # [    9.465370] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
server # [    9.469761] cfg80211: failed to load regulatory.db
server # 
server # [    9.350455] systemd[1]: Started Name Service Cache Daemon.
server # [    9.355004] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.363648] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
server # [    9.366947] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.391708] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
server # [    9.540029] 8021q: adding VLAN 0 to HW filter on device eth1
server # [    9.409989] systemd-logind[619]: New seat seat0.
server # [    9.425557] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.445512] network-addresses-eth1-start[637]: adding address 192.168.1.3/24... done
server # [    9.454049] systemd-logind[619]: Watching system buttons on /dev/input/event2 (Power Button)
server # [    9.458581] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
server # [    9.461649] systemd[1]: Started D-Bus System Message Bus.
server # [    9.465554] nscd[638]: 638 monitoring directory `/etc` (2)
server # [    9.468679] systemd-logind[619]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
server # [    9.487637] systemd-logind[619]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
server # [    9.504174] systemd[1]: Finished Address configuration of eth1.
server # [    9.642200] 8021q: adding VLAN 0 to HW filter on device eth0
server # [    9.520997] systemd[1]: Starting Networking Setup...
server # [    9.524749] dhcpcd[571]: eth0: waiting for carrier
server # [    9.532671] dhcpcd[571]: eth0: carrier acquired
server # [    9.544922] dhcpcd[571]: DUID 00:01:00:01:29:65:fd:73:52:54:00:12:34:56
server # [    9.547450] dhcpcd[571]: eth0: IAID 00:12:34:56
server # [    9.549761] dhcpcd[571]: eth0: adding address fe80::5054:ff:fe12:3456
server # [    9.575607] dbus-daemon[659]: dbus[659]: Unknown username "systemd-timesync" in message bus configuration file
server # [    9.645189] dbus-daemon[659]: [system] Successfully activated service 'org.freedesktop.systemd1'
server # [    9.649232] systemd[1]: Started User Login Management.
server # [    9.685271] systemd[1]: Finished Networking Setup.
server # [    9.694919] systemd[1]: Starting Extra networking commands....
server # [    9.729243] systemd[1]: Finished Extra networking commands..
server # [    9.731972] dhcpcd[571]: eth0: soliciting a DHCP lease
server # [    9.739045] systemd[1]: Reached target Network.
server # [    9.744024] systemd[1]: Starting Permit User Sessions...
server # [    9.901063] NET: Registered PF_PACKET protocol family
server # [    9.773607] dhcpcd[571]: eth0: offered 10.0.2.15 from 10.0.2.2
server # [    9.776548] dhcpcd[571]: eth0: leased 10.0.2.15 for 86400 seconds
server # [    9.778884] dhcpcd[571]: eth0: adding route to 10.0.2.0/24
server # [    9.790421] dhcpcd[571]: eth0: adding default route via 10.0.2.2
server # [    9.805006] systemd[1]: Finished Permit User Sessions.
server # [    9.810510] systemd[1]: Started Getty on tty1.
server # [    9.812515] systemd[1]: Reached target Login Prompts.
server # [    9.888821] nscd[638]: 638 monitored file `/etc/resolv.conf` was written to
server # [    9.925365] systemd[1]: Stopping Name Service Cache Daemon...
server # [    9.929844] systemd[1]: nscd.service: Deactivated successfully.
server # [    9.931407] systemd[1]: Stopped Name Service Cache Daemon.
server # [    9.943558] systemd[1]: Starting Name Service Cache Daemon...
server # [    9.974946] nscd[773]: 773 monitoring file `/etc/passwd` (1)
server # [    9.976567] nscd[773]: 773 monitoring directory `/etc` (2)
server # [    9.978457] nscd[773]: 773 monitoring file `/etc/group` (3)
server # [    9.980825] nscd[773]: 773 monitoring directory `/etc` (2)
server # [    9.982998] nscd[773]: 773 monitoring file `/etc/hosts` (4)
server # [    9.984959] nscd[773]: 773 monitoring directory `/etc` (2)
server # [    9.986694] nscd[773]: 773 monitoring file `/etc/resolv.conf` (5)
server # [    9.988483] nscd[773]: 773 monitoring directory `/etc` (2)
server # [    9.990409] nscd[773]: 773 monitoring file `/etc/services` (6)
server # [    9.992811] nscd[773]: 773 monitoring directory `/etc` (2)
server # [    9.999448] nscd[773]: 773 monitoring file `/etc/netgroup` (7)
server # [   10.000738] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.001943] nscd[773]: 773 monitoring file `/etc/nsswitch.conf` (8)
server # [   10.004584] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.007444] dhcpcd[560]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
server # [   10.019416] nscd[773]: 773 monitoring file `/etc/nsswitch.conf` (8)
server # [   10.024722] systemd[1]: Started Name Service Cache Daemon.
server # [   10.027784] dhcpcd[560]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
server # [   10.034533] dhcpcd[560]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
server # [   10.038148] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.039319] systemd[1]: Started DHCP Client.
server # [   10.040195] nscd[773]: 773 monitoring file `/etc/nsswitch.conf` (8)
server # [   10.041210] systemd[1]: Reached target Network is Online.
server # [   10.042374] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.043752] systemd[1]: Reached target Multi-User System.
server # [   10.051727] nscd[773]: 773 monitoring file `/etc/nsswitch.conf` (8)
server # [   10.057387] systemd[1]: Starting NFS Mount Daemon...
server # [   10.062695] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.065017] systemd[1]: Starting NFS status monitor for NFSv2/3 locking....
server # [   10.068541] nscd[773]: 773 monitoring file `/etc/nsswitch.conf` (8)
server # [   10.070635] nscd[773]: 773 monitoring directory `/etc` (2)
server # [   10.072518] dhcpcd[571]: eth0: soliciting an IPv6 router
server # [   10.117699] rpc.statd[793]: Version 2.5.1 starting
server # [   10.119860] rpc.statd[793]: Flags: TI-RPC
server # [   10.128010] rpc.statd[793]: Initializing NSM state
server # [   10.229765] rpc.statd[793]: Running as root.  chown /var/lib/nfs to choose different user
server # [   10.260953] systemd[1]: Started NFS status monitor for NFSv2/3 locking..
server # [   10.284542] systemd[1]: Started NFS Mount Daemon.
server # [   10.288148] rpc.mountd[796]: Version 2.5.1 starting
server # [   10.290631] systemd[1]: Starting NFS server and services...
server # [   10.524818] NFSD: Using nfsdcld client tracking operations.
server # [   10.525993] NFSD: no clients to reclaim, skipping NFSv4 grace period (net f0000098)
server # [   10.430022] systemd[1]: Finished NFS server and services.
server # [   10.437397] systemd[1]: Starting Notify NFS peers of a restart...
server # [   10.475319] sm-notify[812]: Version 2.5.1 starting
server # [   10.574672] systemd[1]: Started Notify NFS peers of a restart.
server # [   10.578789] systemd[1]: Startup finished in 4.791s (kernel) + 5.786s (userspace) = 10.578s.
(finished: waiting for unit nfs-server, in 11.36 seconds)
server: must succeed: systemctl start network-online.target
(finished: must succeed: systemctl start network-online.target, in 0.08 seconds)
server: waiting for unit network-online.target
(finished: waiting for unit network-online.target, in 0.17 seconds)
start all VMs
client1: starting vm
server # [   10.969879] systemd-udevd[519]: vtcon0: Process '/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
client1: waiting for monitor prompt
client1 # Formatting '/build/vm-state-client1/client1.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
(finished: waiting for monitor prompt, in 0.00 seconds)
client1: QEMU running (pid 86)
client2: starting vm
client2: waiting for monitor prompt
client2 # Formatting '/build/vm-state-client2/client2.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
(finished: waiting for monitor prompt, in 0.01 seconds)
client2: QEMU running (pid 99)
(finished: start all VMs, in 0.18 seconds)
client1: waiting for unit data.mount
client1: waiting for the VM to finish booting
client1 # cSeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)
client1 # 
client1 # 
client1 # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF8EDE0+3FEEEDE0 CA00
client1 # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
client1 # 
client1 # 
client1 # 
client1 # 
client1 # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF8EDE0 3FEEEDE0 CB00
client1 # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
client1 # 
client1 # 
server # [   11.456263] dhcpcd[571]: eth0: Router Advertisement from fe80::2
server # [   11.457687] dhcpcd[571]: eth0: adding address fec0::5054:ff:fe12:3456/64
server # [   11.459663] dhcpcd[571]: eth0: adding route to fec0::/64
server # [   11.460850] dhcpcd[571]: eth0: adding default route via fe80::2
client2 # cSeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)
client2 # 
client2 # 
client2 # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF8EDE0+3FEEEDE0 CA00
client2 # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
client2 # 
client2 # 
client2 # 
client2 # 
client2 # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF8EDE0 3FEEEDE0 CB00
client1 # Booting from ROM...
client2 # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
client2 # 
client2 # 
client1 # Probing EDD (edd=off to disable)... ok
client2 # Booting from ROM...
client1 # c[    0.000000] Linux version 5.15.12 (nixbld@localhost) (gcc (GCC) 10.3.0, GNU ld (GNU Binutils) 2.35.2) #1-NixOS SMP Wed Dec 29 11:29:03 UTC 2021
client1 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git/init regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration console=ttyS0
client1 # [    0.000000] x86/fpu: x87 FPU will use FXSAVE
client1 # [    0.000000] signal: max sigframe size: 1440
client1 # [    0.000000] BIOS-provided physical RAM map:
client1 # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client1 # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client1 # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client1 # [    0.000000] NX (Execute Disable) protection: active
client1 # [    0.000000] SMBIOS 2.8 present.
client1 # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
client1 # [    0.000000] Hypervisor detected: KVM
client1 # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
client1 # [    0.000000] kvm-clock: cpu 0, msr 11982001, primary cpu clock
client1 # [    0.000001] kvm-clock: using sched offset of 1387884639 cycles
client1 # [    0.000007] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
client1 # [    0.000013] tsc: Detected 3593.248 MHz processor
client1 # [    0.000707] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client1 # [    0.000755] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
client1 # [    0.002978] found SMP MP-table at [mem 0x000f5a60-0x000f5a6f]
client1 # [    0.003234] RAMDISK: [mem 0x3ead0000-0x3ffcffff]
client1 # [    0.003253] ACPI: Early table checksum verification disabled
client1 # [    0.003297] ACPI: RSDP 0x00000000000F5880 000014 (v00 BOCHS )
client1 # [    0.003306] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003313] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003322] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003325] ACPI: FACS 0x000000003FFE0000 000040
client1 # [    0.003328] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003331] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003334] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003336] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b]
client1 # [    0.003338] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7]
client1 # [    0.003340] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client1 # [    0.003341] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3]
client1 # [    0.003343] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b]
client1 # [    0.003344] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943]
client1 # [    0.003784] No NUMA configuration found
client1 # [    0.003786] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
client1 # [    0.003793] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff]
client1 # [    0.003856] Zone ranges:
client1 # [    0.003863]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client1 # [    0.003868]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
client1 # [    0.003870]   Normal   empty
client1 # [    0.003872]   Device   empty
client1 # [    0.003873] Movable zone start for each node
client1 # [    0.003876] Early memory node ranges
client1 # [    0.003876]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client1 # [    0.003903]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client1 # [    0.003905] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
client1 # [    0.020292] On node 0, zone DMA: 1 pages in unavailable ranges
client1 # [    0.020481] On node 0, zone DMA: 97 pages in unavailable ranges
client1 # [    0.067702] On node 0, zone DMA32: 37 pages in unavailable ranges
client1 # [    0.068480] ACPI: PM-Timer IO Port: 0x608
client1 # [    0.068499] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
client1 # [    0.068529] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client1 # [    0.068533] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client1 # [    0.068535] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
client1 # [    0.068540] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client1 # [    0.068546] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client1 # [    0.068548] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client1 # [    0.068551] ACPI: Using ACPI (MADT) for SMP configuration information
client1 # [    0.068553] ACPI: HPET id: 0x8086a201 base: 0xfed00000
client2 # Probing EDD (edd=off to disable)... oc[    0.000000] Linux version 5.15.12 (nixbld@localhost) (gcc (GCC) 10.3.0, GNU ld (GNU Binutils) 2.35.2) #1-NixOS SMP Wed Dec 29 11:29:03 UTC 2021
client1 # [    0.068562] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
client1 # [    0.068609] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
client1 # [    0.068612] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
client2 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/hfrr6xcp1vy47flaws5829gvyry2610g-nixos-system-client2-22.05pre-git/init regInfo=/nix/store/yknhzx2k55mk4mmjfx5zhwaap5p7hg0d-closure-info/registration console=ttyS0
client1 # [    0.068613] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
client2 # [    0.000000] x86/fpu: x87 FPU will use FXSAVE
client2 # [    0.000000] signal: max sigframe size: 1440
client1 # [    0.068614] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
client2 # [    0.000000] BIOS-provided physical RAM map:
client2 # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client1 # [    0.068617] [mem 0x40000000-0xfeffbfff] available for PCI devices
client1 # [    0.068619] Booting paravirtualized kernel on KVM
client2 # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client2 # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client1 # [    0.068626] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
client2 # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client1 # [    0.073510] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
client2 # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client2 # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client1 # [    0.121275] percpu: Embedded 55 pages/cpu s186456 r8192 d30632 u2097152
client1 # [    0.121350] kvm-guest: stealtime: cpu 0, msr 3d81c080
client2 # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client2 # [    0.000000] NX (Execute Disable) protection: active
client1 # [    0.121358] kvm-guest: PV spinlocks disabled, no host support
client2 # [    0.000000] SMBIOS 2.8 present.
client1 # [    0.121367] Built 1 zonelists, mobility grouping on.  Total pages: 257755
client2 # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
client2 # [    0.000000] Hypervisor detected: KVM
client2 # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
client2 # [    0.000000] kvm-clock: cpu 0, msr 1c982001, primary cpu clock
client1 # [    0.121370] Policy zone: DMA32
client2 # [    0.000003] kvm-clock: using sched offset of 1382770951 cycles
client2 # [    0.000010] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
client2 # [    0.000015] tsc: Detected 3593.248 MHz processor
client2 # [    0.000914] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client2 # [    0.000969] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
client2 # [    0.006755] found SMP MP-table at [mem 0x000f5a60-0x000f5a6f]
client2 # [    0.007005] RAMDISK: [mem 0x3ead0000-0x3ffcffff]
client1 # [    0.121374] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git/init regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration console=ttyS0
client2 # [    0.007024] ACPI: Early table checksum verification disabled
client2 # [    0.007073] ACPI: RSDP 0x00000000000F5880 000014 (v00 BOCHS )
client1 # [    0.121554] Unknown kernel command line parameters "regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration", will be passed to user space.
client2 # [    0.007082] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.121602] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client1 # [    0.122068] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
client2 # [    0.007089] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.122101] mem auto-init: stack:off, heap alloc:off, heap free:off
client2 # [    0.007097] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client2 # [    0.007101] ACPI: FACS 0x000000003FFE0000 000040
client1 # [    0.133642] Memory: 974596K/1048036K available (12295K kernel code, 2264K rwdata, 6216K rodata, 1760K init, 2684K bss, 73180K reserved, 0K cma-reserved)
client2 # [    0.007104] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.133723] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client2 # [    0.007107] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.133742] ftrace: allocating 34890 entries in 137 pages
client2 # [    0.007110] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.150133] ftrace: allocated 137 pages with 3 groups
client1 # [    0.152382] rcu: Hierarchical RCU implementation.
client2 # [    0.007113] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b]
client1 # [    0.152386] rcu:   RCU event tracing is enabled.
client1 # [    0.152387] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client2 # [    0.007114] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7]
client1 # [    0.152389]        Trampoline variant of Tasks RCU enabled.
client2 # [    0.007116] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client2 # [    0.007117] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3]
client1 # [    0.152390]        Rude variant of Tasks RCU enabled.
client1 # [    0.152391]        Tracing variant of Tasks RCU enabled.
client1 # [    0.152392] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
client2 # [    0.007118] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b]
client1 # [    0.152393] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
client2 # [    0.007119] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943]
client1 # [    0.158947] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
client2 # [    0.007537] No NUMA configuration found
client2 # [    0.007540] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
client1 # [    0.159672] random: get_random_bytes called from start_kernel+0x4b0/0x680 with crng_init=0
client1 # [    0.166995] Console: colour VGA+ 80x25
client2 # [    0.007547] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff]
client1 # [    0.462410] printk: console [ttyS0] enabled
client2 # [    0.007645] Zone ranges:
client1 # [    0.463556] ACPI: Core revision 20210730
client2 # [    0.007652]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client1 # [    0.465671] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
client1 # [    0.469454] APIC: Switch to symmetric I/O mode setup
client2 # [    0.007657]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
client1 # [    0.472259] x2apic enabled
client1 # [    0.473724] Switched APIC routing to physical x2apic.
client2 # [    0.007658]   Normal   empty
client2 # [    0.007660]   Device   empty
client2 # [    0.007661] Movable zone start for each node
client1 # [    0.479727] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
client2 # [    0.007664] Early memory node ranges
client1 # [    0.484654] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client1 # [    0.489110] Calibrating delay loop (skipped) preset value.. 7186.49 BogoMIPS (lpj=3593248)
client1 # [    0.490105] pid_max: default: 32768 minimum: 301
client2 # [    0.007665]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client1 # [    0.491130] LSM: Security Framework initializing
client2 # [    0.007686]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client1 # [    0.492131] Yama: becoming mindful.
client2 # [    0.007688] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
client1 # [    0.493115] SELinux:  Initializing.
client2 # [    0.010344] On node 0, zone DMA: 1 pages in unavailable ranges
client1 # [    0.494157] LSM support for eBPF active
client1 # [    0.495128] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client1 # [    0.496122] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client2 # [    0.010508] On node 0, zone DMA: 97 pages in unavailable ranges
client1 # [    0.499447] process: using AMD E400 aware idle routine
client1 # [    0.500096] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
client2 # [    0.059816] On node 0, zone DMA32: 37 pages in unavailable ranges
client1 # [    0.500096] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
client2 # [    0.060646] ACPI: PM-Timer IO Port: 0x608
client2 # [    0.060667] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
client2 # [    0.060698] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client1 # [    0.500113] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
client2 # [    0.060702] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client2 # [    0.060704] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
client1 # [    0.501105] Spectre V2 : Mitigation: Full AMD retpoline
client1 # [    0.503100] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
client2 # [    0.060708] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client2 # [    0.060714] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client2 # [    0.060716] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client2 # [    0.060719] ACPI: Using ACPI (MADT) for SMP configuration information
client2 # [    0.060720] ACPI: HPET id: 0x8086a201 base: 0xfed00000
client1 # [    0.513096] Freeing SMP alternatives memory: 32K
client2 # [    0.060729] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
client2 # [    0.060760] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
client2 # [    0.060762] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
client2 # [    0.060764] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
client2 # [    0.060765] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
client2 # [    0.060767] [mem 0x40000000-0xfeffbfff] available for PCI devices
client2 # [    0.060768] Booting paravirtualized kernel on KVM
client2 # [    0.060776] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
client2 # [    0.068489] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
client2 # [    0.074767] percpu: Embedded 55 pages/cpu s186456 r8192 d30632 u2097152
client2 # [    0.074823] kvm-guest: stealtime: cpu 0, msr 3d81c080
client2 # [    0.074829] kvm-guest: PV spinlocks disabled, no host support
client2 # [    0.074836] Built 1 zonelists, mobility grouping on.  Total pages: 257755
client2 # [    0.074838] Policy zone: DMA32
client2 # [    0.074841] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/hfrr6xcp1vy47flaws5829gvyry2610g-nixos-system-client2-22.05pre-git/init regInfo=/nix/store/yknhzx2k55mk4mmjfx5zhwaap5p7hg0d-closure-info/registration console=ttyS0
client2 # [    0.075009] Unknown kernel command line parameters "regInfo=/nix/store/yknhzx2k55mk4mmjfx5zhwaap5p7hg0d-closure-info/registration", will be passed to user space.
client2 # [    0.075079] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client2 # [    0.075539] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
client2 # [    0.075569] mem auto-init: stack:off, heap alloc:off, heap free:off
client2 # [    0.081936] Memory: 974596K/1048036K available (12295K kernel code, 2264K rwdata, 6216K rodata, 1760K init, 2684K bss, 73180K reserved, 0K cma-reserved)
client2 # [    0.082015] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client2 # [    0.082038] ftrace: allocating 34890 entries in 137 pages
client2 # [    0.099198] ftrace: allocated 137 pages with 3 groups
client2 # [    0.161822] rcu: Hierarchical RCU implementation.
client2 # [    0.161827] rcu:   RCU event tracing is enabled.
client2 # [    0.161829] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client2 # [    0.161831]        Trampoline variant of Tasks RCU enabled.
client2 # [    0.161832]        Rude variant of Tasks RCU enabled.
client2 # [    0.161833]        Tracing variant of Tasks RCU enabled.
client2 # [    0.161834] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
client1 # [    0.588203] smpboot: CPU0: AMD QEMU Virtual CPU version 2.5+ (family: 0xf, model: 0x6b, stepping: 0x1)
client2 # [    0.161835] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
client1 # [    0.589455] Performance Events: AMD PMU driver.
client2 # [    0.166157] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
client1 # [    0.590102] ... version:                0
client1 # [    0.591098] ... bit width:              48
client1 # [    0.592098] ... generic registers:      4
client1 # [    0.593098] ... value mask:             0000ffffffffffff
client2 # [    0.166512] random: get_random_bytes called from start_kernel+0x4b0/0x680 with crng_init=0
client2 # [    0.171858] Console: colour VGA+ 80x25
client2 # [    0.503684] printk: console [ttyS0] enabled
client1 # [    0.594100] ... max period:             00007fffffffffff
client2 # [    0.505279] ACPI: Core revision 20210730
client1 # [    0.595105] ... fixed-purpose events:   0
client2 # [    0.508904] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
client1 # [    0.597099] ... event mask:             000000000000000f
client2 # [    0.512578] APIC: Switch to symmetric I/O mode setup
client2 # [    0.514776] x2apic enabled
client1 # [    0.599199] rcu: Hierarchical SRCU implementation.
client1 # [    0.601194] smp: Bringing up secondary CPUs ...
client2 # [    0.516380] Switched APIC routing to physical x2apic.
client1 # [    0.602105] smp: Brought up 1 node, 1 CPU
client1 # [    0.603103] smpboot: Max logical packages: 1
client2 # [    0.523825] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
client1 # [    0.604102] smpboot: Total of 1 processors activated (7186.49 BogoMIPS)
client1 # [    0.605552] devtmpfs: initialized
client2 # [    0.525845] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client1 # [    0.606175] x86/mm: Memory block size: 128MB
client2 # [    0.531115] Calibrating delay loop (skipped) preset value.. 7186.49 BogoMIPS (lpj=3593248)
client2 # [    0.532113] pid_max: default: 32768 minimum: 301
client1 # [    0.607504] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client2 # [    0.533138] LSM: Security Framework initializing
client1 # [    0.608111] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
client1 # [    0.609199] pinctrl core: initialized pinctrl subsystem
client2 # [    0.534293] Yama: becoming mindful.
client2 # [    0.535126] SELinux:  Initializing.
client1 # [    0.611302] NET: Registered PF_NETLINK/PF_ROUTE protocol family
client2 # [    0.536147] LSM support for eBPF active
client1 # [    0.612324] audit: initializing netlink subsys (disabled)
client2 # [    0.537149] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client1 # [    0.614208] thermal_sys: Registered thermal governor 'bang_bang'
client1 # [    0.614211] thermal_sys: Registered thermal governor 'step_wise'
client2 # [    0.538131] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client1 # [    0.615100] thermal_sys: Registered thermal governor 'user_space'
client1 # [    0.616117] cpuidle: using governor menu
client1 # [    0.618118] audit: type=2000 audit(1641234679.745:1): state=initialized audit_enabled=0 res=1
client2 # [    0.542119] process: using AMD E400 aware idle routine
client1 # [    0.619256] ACPI: bus type PCI registered
client1 # [    0.620101] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
client2 # [    0.543116] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
client1 # [    0.621502] PCI: Using configuration type 1 for base access
client2 # [    0.544113] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
client1 # [    0.624172] Kprobes globally optimized
client1 # [    0.625475] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
client1 # [    0.627327] ACPI: Added _OSI(Module Device)
client1 # [    0.628104] ACPI: Added _OSI(Processor Device)
client2 # [    0.545122] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
client1 # [    0.629100] ACPI: Added _OSI(3.0 _SCP Extensions)
client2 # [    0.546114] Spectre V2 : Mitigation: Full AMD retpoline
client1 # [    0.630114] ACPI: Added _OSI(Processor Aggregator Device)
client1 # [    0.631170] ACPI: Added _OSI(Linux-Dell-Video)
client2 # [    0.547113] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
client1 # [    0.632120] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
client2 # [    0.556106] Freeing SMP alternatives memory: 32K
client1 # [    0.633115] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)
client1 # [    0.635401] ACPI: 1 ACPI AML tables successfully acquired and loaded
client1 # [    0.638195] ACPI: Interpreter enabled
client1 # [    0.639118] ACPI: PM: (supports S0 S3 S4 S5)
client1 # [    0.640102] ACPI: Using IOAPIC for interrupt routing
client1 # [    0.641168] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
client1 # [    0.642263] ACPI: Enabled 2 GPEs in block 00 to 0F
client1 # [    0.646922] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
client1 # [    0.647117] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
client1 # [    0.648125] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
client1 # [    0.650348] acpiphp: Slot [3] registered
client1 # [    0.652134] acpiphp: Slot [4] registered
client1 # [    0.653153] acpiphp: Slot [5] registered
client1 # [    0.654149] acpiphp: Slot [6] registered
client1 # [    0.655171] acpiphp: Slot [7] registered
client1 # [    0.656151] acpiphp: Slot [8] registered
client1 # [    0.657125] acpiphp: Slot [9] registered
client1 # [    0.658174] acpiphp: Slot [10] registered
client1 # [    0.659147] acpiphp: Slot [11] registered
client1 # [    0.660533] acpiphp: Slot [12] registered
client1 # [    0.661159] acpiphp: Slot [13] registered
client1 # [    0.662164] acpiphp: Slot [14] registered
client1 # [    0.663142] acpiphp: Slot [15] registered
client1 # [    0.664149] acpiphp: Slot [16] registered
client1 # [    0.665132] acpiphp: Slot [17] registered
client1 # [    0.666153] acpiphp: Slot [18] registered
client1 # [    0.667148] acpiphp: Slot [19] registered
client1 # [    0.668132] acpiphp: Slot [20] registered
client1 # [    0.669124] acpiphp: Slot [21] registered
client1 # [    0.670146] acpiphp: Slot [22] registered
client1 # [    0.671130] acpiphp: Slot [23] registered
client1 # [    0.672131] acpiphp: Slot [24] registered
client1 # [    0.673143] acpiphp: Slot [25] registered
client1 # [    0.675109] acpiphp: Slot [26] registered
client1 # [    0.676129] acpiphp: Slot [27] registered
client1 # [    0.677195] acpiphp: Slot [28] registered
client1 # [    0.678137] acpiphp: Slot [29] registered
client1 # [    0.679130] acpiphp: Slot [30] registered
client1 # [    0.680146] acpiphp: Slot [31] registered
client2 # [    0.640182] smpboot: CPU0: AMD QEMU Virtual CPU version 2.5+ (family: 0xf, model: 0x6b, stepping: 0x1)
client1 # [    0.681117] PCI host bridge to bus 0000:00
client1 # [    0.682101] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
client1 # [    0.683102] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
client2 # [    0.642483] Performance Events: AMD PMU driver.
client2 # [    0.643117] ... version:                0
client1 # [    0.684101] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
client1 # [    0.686109] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
client2 # [    0.644112] ... bit width:              48
client2 # [    0.645114] ... generic registers:      4
client1 # [    0.687126] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
client1 # [    0.688107] pci_bus 0000:00: root bus resource [bus 00-ff]
client2 # [    0.646111] ... value mask:             0000ffffffffffff
client1 # [    0.689508] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
client2 # [    0.647129] ... max period:             00007fffffffffff
client1 # [    0.691670] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
client1 # [    0.693210] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
client2 # [    0.649109] ... fixed-purpose events:   0
client2 # [    0.650111] ... event mask:             000000000000000f
client2 # [    0.651297] rcu: Hierarchical SRCU implementation.
client1 # [    0.698102] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
client2 # [    0.652548] smp: Bringing up secondary CPUs ...
client2 # [    0.653114] smp: Brought up 1 node, 1 CPU
client2 # [    0.654110] smpboot: Max logical packages: 1
client1 # [    0.704100] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
client2 # [    0.655110] smpboot: Total of 1 processors activated (7186.49 BogoMIPS)
client1 # [    0.705102] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
client2 # [    0.656524] devtmpfs: initialized
client1 # [    0.706426] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
client2 # [    0.657182] x86/mm: Memory block size: 128MB
client1 # [    0.707100] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
client1 # [    0.709368] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
client2 # [    0.658553] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client1 # [    0.713436] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
client2 # [    0.659122] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
client2 # [    0.660218] pinctrl core: initialized pinctrl subsystem
client1 # [    0.717394] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
client2 # [    0.661552] NET: Registered PF_NETLINK/PF_ROUTE protocol family
client1 # [    0.719415] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client2 # [    0.662236] audit: initializing netlink subsys (disabled)
client1 # [    0.720118] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
client2 # [    0.663398] thermal_sys: Registered thermal governor 'bang_bang'
client2 # [    0.663400] thermal_sys: Registered thermal governor 'step_wise'
client1 # [    0.721501] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
client2 # [    0.664112] thermal_sys: Registered thermal governor 'user_space'
client2 # [    0.665133] cpuidle: using governor menu
client2 # [    0.667122] audit: type=2000 audit(1641234679.933:1): state=initialized audit_enabled=0 res=1
client2 # [    0.668293] ACPI: bus type PCI registered
client2 # [    0.669110] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
client1 # [    0.724652] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
client2 # [    0.670399] PCI: Using configuration type 1 for base access
client2 # [    0.672731] Kprobes globally optimized
client2 # [    0.673312] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
client1 # [    0.731144] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
client2 # [    0.675312] ACPI: Added _OSI(Module Device)
client2 # [    0.677111] ACPI: Added _OSI(Processor Device)
client2 # [    0.678120] ACPI: Added _OSI(3.0 _SCP Extensions)
client2 # [    0.679160] ACPI: Added _OSI(Processor Aggregator Device)
client2 # [    0.680129] ACPI: Added _OSI(Linux-Dell-Video)
client1 # [    0.739691] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
client2 # [    0.681124] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
client1 # [    0.743250] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
client2 # [    0.682118] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)
client2 # [    0.684620] ACPI: 1 ACPI AML tables successfully acquired and loaded
client1 # [    0.746102] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
client2 # [    0.687079] ACPI: Interpreter enabled
client1 # [    0.748748] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
client2 # [    0.687137] ACPI: PM: (supports S0 S3 S4 S5)
client2 # [    0.688117] ACPI: Using IOAPIC for interrupt routing
client2 # [    0.689156] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
client2 # [    0.690301] ACPI: Enabled 2 GPEs in block 00 to 0F
client1 # [    0.754102] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
client2 # [    0.694451] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
client1 # [    0.757102] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
client2 # [    0.696110] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
client1 # [    0.760414] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
client1 # [    0.762604] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
client2 # [    0.697140] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
client2 # [    0.698287] acpiphp: Slot [3] registered
client2 # [    0.699148] acpiphp: Slot [4] registered
client2 # [    0.700172] acpiphp: Slot [5] registered
client1 # [    0.768099] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
client2 # [    0.701152] acpiphp: Slot [6] registered
client2 # [    0.702380] acpiphp: Slot [7] registered
client2 # [    0.703161] acpiphp: Slot [8] registered
client1 # [    0.774156] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
client2 # [    0.704157] acpiphp: Slot [9] registered
client2 # [    0.705146] acpiphp: Slot [10] registered
client2 # [    0.706163] acpiphp: Slot [11] registered
client1 # [    0.777101] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
client2 # [    0.707138] acpiphp: Slot [12] registered
client2 # [    0.708143] acpiphp: Slot [13] registered
client2 # [    0.709171] acpiphp: Slot [14] registered
client2 # [    0.710147] acpiphp: Slot [15] registered
client2 # [    0.711142] acpiphp: Slot [16] registered
client1 # [    0.781103] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
client2 # [    0.712146] acpiphp: Slot [17] registered
client2 # [    0.713192] acpiphp: Slot [18] registered
client2 # [    0.714147] acpiphp: Slot [19] registered
client2 # [    0.715165] acpiphp: Slot [20] registered
client1 # [    0.786102] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
client2 # [    0.716157] acpiphp: Slot [21] registered
client2 # [    0.717163] acpiphp: Slot [22] registered
client2 # [    0.718147] acpiphp: Slot [23] registered
client2 # [    0.719150] acpiphp: Slot [24] registered
client2 # [    0.720166] acpiphp: Slot [25] registered
client2 # [    0.721169] acpiphp: Slot [26] registered
client2 # [    0.722147] acpiphp: Slot [27] registered
client2 # [    0.723161] acpiphp: Slot [28] registered
client2 # [    0.724174] acpiphp: Slot [29] registered
client2 # [    0.725158] acpiphp: Slot [30] registered
client2 # [    0.726154] acpiphp: Slot [31] registered
client2 # [    0.727134] PCI host bridge to bus 0000:00
client2 # [    0.728114] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
client1 # [    0.793144] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
client2 # [    0.729122] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
client2 # [    0.730114] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
client1 # [    0.796102] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
client2 # [    0.731113] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
client2 # [    0.732133] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
client1 # [    0.799099] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
client2 # [    0.733113] pci_bus 0000:00: root bus resource [bus 00-ff]
client2 # [    0.734255] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
client2 # [    0.736305] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
client2 # [    0.738913] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
client1 # [    0.807118] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
client2 # [    0.743112] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
client2 # [    0.746463] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
client2 # [    0.747110] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
client1 # [    0.812758] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
client2 # [    0.748112] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
client2 # [    0.749112] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
client2 # [    0.750438] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
client1 # [    0.815274] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
client2 # [    0.756113] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
client1 # [    0.819103] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
client2 # [    0.758466] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
client2 # [    0.761116] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client2 # [    0.762124] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
client2 # [    0.763610] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
client1 # [    0.824800] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
client1 # [    0.827831] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
client2 # [    0.765711] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
client1 # [    0.830100] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
client2 # [    0.769154] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
client1 # [    0.832677] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
client2 # [    0.778159] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
client2 # [    0.780469] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
client1 # [    0.839109] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
client2 # [    0.783112] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
client1 # [    0.844216] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
client1 # [    0.846633] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
client2 # [    0.786112] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
client1 # [    0.850102] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
client2 # [    0.791113] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
client2 # [    0.793116] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
client1 # [    0.855671] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
client2 # [    0.796760] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
client1 # [    0.857643] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
client2 # [    0.798946] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
client1 # [    0.860138] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
client2 # [    0.802977] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
client1 # [    0.863533] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
client2 # [    0.805548] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
client1 # [    0.867101] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
client2 # [    0.807111] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
client1 # [    0.870770] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
client2 # [    0.809756] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
client1 # [    0.873099] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
client1 # [    0.875100] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
client2 # [    0.814111] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
client1 # [    0.879627] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
client2 # [    0.817845] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
client1 # [    0.883100] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
client2 # [    0.820110] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
client2 # [    0.823109] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
client1 # [    0.886813] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
client2 # [    0.828110] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
client1 # [    0.893102] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
client2 # [    0.832604] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
client2 # [    0.835110] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
client1 # [    0.899130] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
client2 # [    0.839110] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
client1 # [    0.900289] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
client1 # [    0.901249] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
client2 # [    0.844110] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
client1 # [    0.902224] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
client1 # [    0.903187] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client1 # [    0.904504] iommu: Default domain type: Translated
client2 # [    0.849565] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
client1 # [    0.905098] iommu: DMA domain TLB invalidation policy: lazy mode
client1 # [    0.906301] pci 0000:00:02.0: vgaarb: setting as boot VGA device
client2 # [    0.852110] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
client1 # [    0.907096] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
client1 # [    0.907163] pci 0000:00:02.0: vgaarb: bridge control possible
client1 # [    0.908106] vgaarb: loaded
client2 # [    0.855721] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
client1 # [    0.910423] NetLabel: Initializing
client1 # [    0.911099] NetLabel:  domain hash size = 128
client1 # [    0.912105] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
client1 # [    0.913145] NetLabel:  unlabeled traffic allowed by default
client1 # [    0.914107] PCI: Using ACPI for IRQ routing
client2 # [    0.860110] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
client1 # [    0.915403] hpet: 3 channels of 0 reserved for per-cpu timers
client1 # [    0.916110] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
client1 # [    0.917098] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
client2 # [    0.864399] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
client2 # [    0.866716] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
client1 # [    0.923206] clocksource: Switched to clocksource kvm-clock
client2 # [    0.869112] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
client2 # [    0.874111] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
client2 # [    0.876113] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
client2 # [    0.878793] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
client2 # [    0.880887] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
client2 # [    0.884113] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
client2 # [    0.888449] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
client2 # [    0.891741] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
client2 # [    0.893111] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
client2 # [    0.899108] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
client2 # [    0.903884] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
client2 # [    0.906114] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
client2 # [    0.911674] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
client2 # [    0.914685] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
client1 # [    1.007988] VFS: Disk quotas dquot_6.6.0
client2 # [    0.916249] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
client2 # [    0.917214] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
client2 # [    0.918218] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
client2 # [    0.920122] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client2 # [    0.921580] iommu: Default domain type: Translated
client2 # [    0.923108] iommu: DMA domain TLB invalidation policy: lazy mode
client2 # [    0.924291] pci 0000:00:02.0: vgaarb: setting as boot VGA device
client1 # [    1.017391] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
client2 # [    0.925106] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
client2 # [    0.925112] pci 0000:00:02.0: vgaarb: bridge control possible
client2 # [    0.926120] vgaarb: loaded
client1 # [    1.026503] pnp: PnP ACPI init
client2 # [    0.928805] NetLabel: Initializing
client2 # [    0.929126] NetLabel:  domain hash size = 128
client1 # [    1.032775] pnp: PnP ACPI: found 6 devices
client2 # [    0.930121] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
client2 # [    0.931353] NetLabel:  unlabeled traffic allowed by default
client2 # [    0.932129] PCI: Using ACPI for IRQ routing
client2 # [    0.934120] hpet: 3 channels of 0 reserved for per-cpu timers
client2 # [    0.935133] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
client2 # [    0.936114] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
client1 # [    1.049336] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
client2 # [    0.940222] clocksource: Switched to clocksource kvm-clock
client1 # [    1.067411] NET: Registered PF_INET protocol family
client1 # [    1.069927] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
client1 # [    1.074536] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client1 # [    1.078837] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
client2 # [    0.955953] VFS: Disk quotas dquot_6.6.0
client1 # [    1.082493] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)
client2 # [    0.957939] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
client1 # [    1.085867] TCP: Hash tables configured (established 8192 bind 8192)
client1 # [    1.088826] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
client2 # [    0.964983] pnp: PnP ACPI init
client2 # [    0.966980] pnp: PnP ACPI: found 6 devices
client1 # [    1.092188] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    1.094921] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    1.099071] NET: Registered PF_UNIX/PF_LOCAL protocol family
client2 # [    0.974949] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
client2 # [    0.977753] NET: Registered PF_INET protocol family
client1 # [    1.101485] NET: Registered PF_XDP protocol family
client2 # [    0.978832] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
client1 # [    1.106386] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
client2 # [    0.981533] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client1 # [    1.109118] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client2 # [    0.984255] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
client1 # [    1.111404] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
client2 # [    0.986519] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)
client2 # [    0.988809] TCP: Hash tables configured (established 8192 bind 8192)
client1 # [    1.114103] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
client2 # [    0.990975] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
client1 # [    1.117985] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
client2 # [    0.993312] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    1.121091] pci 0000:00:01.0: PIIX3: Enabling Passive Release
client2 # [    0.995611] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    1.123742] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
client1 # [    1.125142] pci 0000:00:01.0: Activating ISA DMA hang workarounds
client2 # [    0.998922] NET: Registered PF_UNIX/PF_LOCAL protocol family
client2 # [    1.000890] NET: Registered PF_XDP protocol family
client2 # [    1.002468] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
client2 # [    1.004146] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client2 # [    1.005628] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
client2 # [    1.008483] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
client2 # [    1.011781] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
client1 # [    1.141554] ACPI: \_SB_.LNKD: Enabled at IRQ 11
client2 # [    1.015036] pci 0000:00:01.0: PIIX3: Enabling Passive Release
client2 # [    1.017310] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
client2 # [    1.020999] pci 0000:00:01.0: Activating ISA DMA hang workarounds
client1 # [    1.161484] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x710 took 33820 usecs
client1 # [    1.164917] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
client1 # [    1.167281] PCI: CLS 0 bytes, default 64
client1 # [    1.168284] Trying to unpack rootfs image as initramfs...
client2 # [    1.042662] ACPI: \_SB_.LNKD: Enabled at IRQ 11
client1 # [    1.172190] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client2 # [    1.059612] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x710 took 34745 usecs
client1 # [    1.187764] Initialise system trusted keyrings
client2 # [    1.061449] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
client2 # [    1.065101] PCI: CLS 0 bytes, default 64
client1 # [    1.189616] workingset: timestamp_bits=40 max_order=18 bucket_order=0
client2 # [    1.067187] Trying to unpack rootfs image as initramfs...
client1 # [    1.199227] zbud: loaded
client2 # [    1.070184] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client1 # [    1.204013] Key type asymmetric registered
client2 # [    1.080589] Initialise system trusted keyrings
client1 # [    1.212121] Asymmetric key parser 'x509' registered
client2 # [    1.087209] workingset: timestamp_bits=40 max_order=18 bucket_order=0
client2 # [    1.094320] zbud: loaded
client2 # [    1.096191] Key type asymmetric registered
client2 # [    1.102138] Asymmetric key parser 'x509' registered
client2 # [    1.104541] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
client1 # [    1.224948] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
client1 # [    1.226820] io scheduler mq-deadline registered
client1 # [    1.227699] io scheduler kyber registered
client1 # [    1.229761] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
client1 # [    1.231253] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
client2 # [    1.120574] io scheduler mq-deadline registered
client2 # [    1.123162] io scheduler kyber registered
client1 # [    1.250686] drop_monitor: Initializing network drop monitor service
client2 # [    1.126752] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
client1 # [    1.257029] NET: Registered PF_INET6 protocol family
client2 # [    1.133394] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
client2 # [    1.142901] drop_monitor: Initializing network drop monitor service
client2 # [    1.150409] NET: Registered PF_INET6 protocol family
client1 # [    1.480781] Freeing initrd memory: 21504K
client1 # [    1.482631] Segment Routing with IPv6
client1 # [    1.484062] In-situ OAM (IOAM) with IPv6
client1 # [    1.485322] IPI shorthand broadcast: enabled
client1 # [    1.487073] sched_clock: Marking stable (1162270844, 324726539)->(1959232876, -472235493)
client1 # [    1.490668] registered taskstats version 1
client1 # [    1.492065] Loading compiled-in X.509 certificates
client1 # [    1.493398] zswap: loaded using pool lzo/zbud
client1 # [    1.494444] Key type ._fscrypt registered
client1 # [    1.495266] Key type .fscrypt registered
client1 # [    1.496200] Key type fscrypt-provisioning registered
client1 # [    1.500185] Freeing unused kernel image (initmem) memory: 1760K
client1 # [    1.501618] Write protecting the kernel read-only data: 22528k
client1 # [    1.504675] Freeing unused kernel image (text/rodata gap) memory: 2040K
client1 # [    1.507796] Freeing unused kernel image (rodata/data gap) memory: 1976K
client1 # [    1.509682] Run /init as init process
client1 # 
client1 # <<< NixOS Stage 1 >>>
client1 # 
client1 # loading module virtio_balloon...
client1 # loading module virtio_console...
client1 # loading module virtio_rng...
client1 # loading module dm_mod...
client1 # [    1.572746] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
client1 # running udev...
client1 # Starting version 249.5
client2 # [    1.489364] Freeing initrd memory: 21504K
client2 # [    1.491572] Segment Routing with IPv6
client2 # [    1.493217] In-situ OAM (IOAM) with IPv6
client1 # [    1.625512] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client2 # [    1.500958] IPI shorthand broadcast: enabled
client1 # [    1.630040] rtc_cmos 00:05: RTC can wake from S4
client2 # [    1.502802] sched_clock: Marking stable (1142134990, 360622088)->(1926965225, -424208147)
client2 # [    1.507334] registered taskstats version 1
client2 # [    1.508770] Loading compiled-in X.509 certificates
client2 # [    1.510349] zswap: loaded using pool lzo/zbud
client2 # [    1.512237] Key type ._fscrypt registered
client2 # [    1.514002] Key type .fscrypt registered
client2 # [    1.515779] Key type fscrypt-provisioning registered
client2 # [    1.520472] Freeing unused kernel image (initmem) memory: 1760K
client2 # [    1.523137] Write protecting the kernel read-only data: 22528k
client2 # [    1.525241] Freeing unused kernel image (text/rodata gap) memory: 2040K
client2 # [    1.527381] Freeing unused kernel image (rodata/data gap) memory: 1976K
client2 # [    1.528720] Run /init as init process
client2 # 
client2 # <<< NixOS Stage 1 >>>
client2 # 
client1 # [    1.666983] serio: i8042 KBD port at 0x60,0x64 irq 1
client1 # [    1.675134] serio: i8042 AUX port at 0x60,0x64 irq 12
client2 # loading module virtio_balloon...
client1 # [    1.677815] rtc_cmos 00:05: registered as rtc0
client1 # [    1.689177] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client2 # loading module virtio_console...
client2 # loading module virtio_rng...
client2 # loading module dm_mod...
client2 # [    1.591702] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
client2 # running udev...
client1 # [    1.723720] ACPI: bus type USB registered
client2 # Starting version 249.5
client1 # [    1.740171] usbcore: registered new interface driver usbfs
client1 # [    1.743134] usbcore: registered new interface driver hub
client1 # [    1.747145] usbcore: registered new device driver usb
client1 # [    1.757293] SCSI subsystem initialized
client1 # [    1.760721] ACPI: \_SB_.LNKC: Enabled at IRQ 10
client1 # [    1.761679] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
client1 # [    1.773454] uhci_hcd: USB Universal Host Controller Interface driver
client2 # [    1.649481] rtc_cmos 00:05: RTC can wake from S4
client2 # [    1.677172] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client2 # [    1.683182] rtc_cmos 00:05: registered as rtc0
client2 # [    1.690187] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client1 # [    1.820204] scsi host0: ata_piix
client2 # [    1.698165] serio: i8042 KBD port at 0x60,0x64 irq 1
client1 # [    1.826172] scsi host1: ata_piix
client1 # [    1.827748] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
client1 # [    1.830602] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
client2 # [    1.709142] serio: i8042 AUX port at 0x60,0x64 irq 12
client1 # [    1.845499] uhci_hcd 0000:00:01.2: UHCI Host Controller
client1 # [    1.848062] random: fast init done
client2 # [    1.721016] SCSI subsystem initialized
client1 # [    1.849080] random: crng init done
client1 # [    1.857136] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client1 # [    1.859050] uhci_hcd 0000:00:01.2: detected 2 ports
client1 # [    1.866267] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100
client2 # [    1.741886] ACPI: \_SB_.LNKC: Enabled at IRQ 10
client2 # [    1.744290] ACPI: bus type USB registered
client1 # [    1.871158] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15
client1 # [    1.873191] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client1 # [    1.876434] usb usb1: Product: UHCI Host Controller
client2 # [    1.751172] usbcore: registered new interface driver usbfs
client1 # [    1.877575] usb usb1: Manufacturer: Linux 5.15.12 uhci_hcd
client1 # [    1.879794] usb usb1: SerialNumber: 0000:00:01.2
client2 # [    1.759178] usbcore: registered new interface driver hub
client2 # [    1.760468] usbcore: registered new device driver usb
client1 # [    1.888143] ACPI: \_SB_.LNKA: Enabled at IRQ 10
client1 # [    1.900185] hub 1-0:1.0: USB hub found
client1 # [    1.901971] hub 1-0:1.0: 2 ports detected
client2 # [    1.790939] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
client1 # [    1.936666] ACPI: \_SB_.LNKB: Enabled at IRQ 11
client2 # [    1.808179] scsi host0: ata_piix
client2 # [    1.813104] uhci_hcd: USB Universal Host Controller Interface driver
client2 # [    1.817195] scsi host1: ata_piix
client2 # [    1.818478] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
client2 # [    1.821644] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
client1 # [    1.992846] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client1 # [    2.005283] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client2 # [    1.907716] uhci_hcd 0000:00:01.2: UHCI Host Controller
client2 # [    1.908794] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client2 # [    1.918162] uhci_hcd 0000:00:01.2: detected 2 ports
client2 # [    1.921094] random: fast init done
client2 # [    1.924159] random: crng init done
client2 # [    1.932270] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100
client2 # [    1.937258] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15
client2 # [    1.941308] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client2 # [    1.945386] usb usb1: Product: UHCI Host Controller
client2 # [    1.947642] usb usb1: Manufacturer: Linux 5.15.12 uhci_hcd
client2 # [    1.953407] usb usb1: SerialNumber: 0000:00:01.2
client2 # [    1.976921] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client2 # [    1.982109] ACPI: \_SB_.LNKA: Enabled at IRQ 10
client2 # [    1.984359] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client1 # [    2.127119] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client2 # [    2.004286] hub 1-0:1.0: USB hub found
client1 # [    2.130928] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client2 # [    2.008152] hub 1-0:1.0: 2 ports detected
client2 # [    2.025876] ACPI: \_SB_.LNKB: Enabled at IRQ 11
client1 # [    2.175804] 9pnet: Installing 9P2000 support
client1 # [    2.209971] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client1 # [    2.220798] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
client1 # [    2.224193] cdrom: Uniform CD-ROM driver Revision: 3.20
client1 # [    2.304951] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
client2 # [    2.180204] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client1 # [    2.309978] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
client1 # [    2.314191] usb 1-1: Product: QEMU USB Tablet
client1 # [    2.316682] usb 1-1: Manufacturer: QEMU
client1 # [    2.319382] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
client1 # [    2.338071] hid: raw HID events driver (C) Jiri Kosina
client1 # [    2.352676] usbcore: registered new interface driver usbhid
client2 # [    2.228774] 9pnet: Installing 9P2000 support
client1 # [    2.355580] usbhid: USB HID core driver
client1 # [    2.359093] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
client2 # [    2.238889] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client1 # [    2.364758] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
client2 # [    2.243292] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client2 # [    2.249860] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
client2 # [    2.251620] cdrom: Uniform CD-ROM driver Revision: 3.20
client1 # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
client1 # %Gstarting device mapper and LVM...
client1 # [    2.506584] clocksource: Switched to clocksource acpi_pm
client1 # mke2fs 1.46.4 (18-Aug-2021)
client1 # Discarding device blocks:      0/262144             done
client1 # Creating filesystem with 262144 4k blocks and 65536 inodes
client1 # Filesystem UUID: 70061711-7274-4dd4-9149-4739ddd55e0c
client1 # Superblock backups stored on blocks:
client1 #       32768, 98304, 163840, 229376
client1 # 
client1 # Allocating group tables: 0/8   done
client1 # Writing inode tables: 0/8   done
client2 # [    2.414843] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
client1 # Creating journal (8192 blocks): done
client1 # Writing superblocks and filesystem accounting information: 0/8   done
client1 # 
client2 # [    2.432983] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
client2 # [    2.446735] usb 1-1: Product: QEMU USB Tablet
client2 # [    2.450517] usb 1-1: Manufacturer: QEMU
client2 # [    2.455363] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
client1 # checking /dev/vda...
client1 # fsck (busybox 1.34.1)
client1 # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client2 # [    2.474745] hid: raw HID events driver (C) Jiri Kosina
client1 # /dev/vda: clean, 11/65536 files, 12955/262144 blocks
client2 # [    2.487776] usbcore: registered new interface driver usbhid
client1 # mounting /dev/vda on /...
client2 # [    2.489154] usbhid: USB HID core driver
client2 # [    2.495298] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
client2 # [    2.508852] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
client2 # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
client2 # %Gstarting device mapper and LVM...
client2 # [    2.573667] clocksource: Switched to clocksource acpi_pm
client2 # mke2fs 1.46.4 (18-Aug-2021)
client1 # [    2.735543] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.
client2 # Discarding device blocks:      0/262144             done
client2 # Creating filesystem with 262144 4k blocks and 65536 inodes
client1 # mounting nix-store on /nix/.ro-store...
client2 # Filesystem UUID: 82947bad-9361-469e-92ea-506496a330af
client2 # Superblock backups stored on blocks:
client2 #       32768, 98304, 163840, 229376
client2 # 
client2 # Allocating group tables: 0/8   done
client1 # [    2.760352] FS-Cache: Loaded
client1 # [    2.765734] 9p: Installing v9fs 9p2000 file system support
client2 # Writing inode tables: 0/8   done
client2 # Creating journal (8192 blocks): done
client1 # [    2.768448] FS-Cache: Netfs '9p' registered for caching
client2 # Writing superblocks and filesystem accounting information: 0/8   done
client2 # 
client1 # mounting tmpfs on /nix/.rw-store...
client2 # checking /dev/vda...
client2 # fsck (busybox 1.34.1)
client2 # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client2 # /dev/vda: clean, 11/65536 files, 12955/262144 blocks
client2 # mounting /dev/vda on /...
client1 # mounting shared on /tmp/shared...
client1 # mounting xchg on /tmp/xchg...
client1 # mounting overlay filesystem on /nix/store...
client2 # [    2.763787] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.
client2 # mounting nix-store on /nix/.ro-store...
client2 # [    2.792081] FS-Cache: Loaded
client2 # [    2.797457] 9p: Installing v9fs 9p2000 file system support
client2 # [    2.799447] FS-Cache: Netfs '9p' registered for caching
client2 # mounting tmpfs on /nix/.rw-store...
client2 # mounting shared on /tmp/shared...
client2 # mounting xchg on /tmp/xchg...
client2 # mounting overlay filesystem on /nix/store...
client1 # 
client1 # <<< NixOS Stage 2 >>>
client1 # 
client2 # 
client2 # <<< NixOS Stage 2 >>>
client2 # 
client2 # [    3.290597] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client1 # [    3.420956] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client2 # [    3.300915] booting system configuration /nix/store/hfrr6xcp1vy47flaws5829gvyry2610g-nixos-system-client2-22.05pre-git
client1 # [    3.444338] booting system configuration /nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git
client1 # running activation script...
client2 # running activation script...
client1 # setting up /etc...
client2 # setting up /etc...
client1 # starting systemd...
client2 # starting systemd...
client1 # [   10.364457] systemd[1]: Inserted module 'autofs4'
client2 # [   10.326300] systemd[1]: Inserted module 'autofs4'
client1 # [   10.454758] systemd[1]: systemd 249.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
client1 # [   10.461376] systemd[1]: Detected virtualization kvm.
client1 # [   10.462592] systemd[1]: Detected architecture x86-64.
client1 # [   10.470222] systemd[1]: Initializing machine ID from random generator.
client2 # [   10.423773] systemd[1]: systemd 249.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
client2 # [   10.432154] systemd[1]: Detected virtualization kvm.
client2 # [   10.433297] systemd[1]: Detected architecture x86-64.
client2 # [   10.445747] systemd[1]: Initializing machine ID from random generator.
client1 # [   10.664538] systemd-fstab-generator[449]: Checking was requested for "nix-store", but it is not a device.
client1 # [   10.668391] systemd-fstab-generator[449]: Checking was requested for "shared", but it is not a device.
client1 # [   10.671955] systemd-fstab-generator[449]: Checking was requested for "xchg", but it is not a device.
client2 # [   10.658327] systemd-fstab-generator[448]: Checking was requested for "nix-store", but it is not a device.
client2 # [   10.662560] systemd-fstab-generator[448]: Checking was requested for "shared", but it is not a device.
client2 # [   10.667641] systemd-fstab-generator[448]: Checking was requested for "xchg", but it is not a device.
client1 # [   11.980958] systemd[1]: Queued start job for default target Multi-User System.
client1 # [   11.985310] systemd[1]: Created slice Slice /system/getty.
client1 # [   11.988051] systemd[1]: Created slice Slice /system/modprobe.
client1 # [   11.990951] systemd[1]: Created slice User and Session Slice.
client1 # [   11.992609] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client1 # [   11.994213] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
client1 # [   11.995779] systemd[1]: Reached target Local Encrypted Volumes.
client1 # [   11.997080] systemd[1]: Reached target Containers.
client1 # [   11.998649] systemd[1]: Reached target Path Units.
client1 # [   11.999759] systemd[1]: Reached target Slice Units.
client1 # [   12.001071] systemd[1]: Reached target Swaps.
client1 # [   12.008619] systemd[1]: Listening on RPCbind Server Activation Socket.
client1 # [   12.010105] systemd[1]: Reached target RPC Port Mapper.
client1 # [   12.017248] systemd[1]: Listening on Process Core Dump Socket.
client1 # [   12.019353] systemd[1]: Listening on Journal Audit Socket.
client1 # [   12.021031] systemd[1]: Listening on Journal Socket (/dev/log).
client1 # [   12.022540] systemd[1]: Listening on Journal Socket.
client1 # [   12.026344] systemd[1]: Listening on udev Control Socket.
client1 # [   12.028229] systemd[1]: Listening on udev Kernel Socket.
client1 # [   12.030565] systemd[1]: Mounting Huge Pages File System...
client1 # [   12.032831] systemd[1]: Mounting POSIX Message Queue File System...
client1 # [   12.036518] systemd[1]: Mounting Kernel Debug File System...
client1 # [   12.038303] systemd[1]: Condition check resulted in Kernel Module supporting RPCSEC_GSS being skipped.
client1 # [   12.045871] systemd[1]: Starting Create List of Static Device Nodes...
client1 # [   12.049303] systemd[1]: Starting Load Kernel Module configfs...
client1 # [   12.051898] systemd[1]: Starting Load Kernel Module drm...
client1 # [   12.068521] systemd[1]: Starting Load Kernel Module fuse...
client1 # [   12.076349] systemd[1]: Starting mount-pstore.service...
client1 # [   12.088687] systemd[1]: Starting RPC Bind...
client1 # [   12.093247] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
client1 # [   12.112706] systemd[1]: Starting Journal Service...
client1 # [   12.135588] systemd[1]: Starting Load Kernel Modules...
client1 # [   12.141952] fuse: init (API version 7.34)
client1 # [   12.153469] Linux agpgart interface v0.103
client1 # [   12.154639] systemd[1]: Starting Remount Root and Kernel File Systems...
client1 # [   12.163818] systemd[1]: Starting Coldplug All udev Devices...
client1 # [   12.189663] systemd[1]: Mounted Huge Pages File System.
client1 # [   12.195669] systemd[1]: Mounted POSIX Message Queue File System.
client1 # [   12.205145] systemd[1]: Mounted Kernel Debug File System.
client1 # [   12.236954] systemd[1]: Finished Create List of Static Device Nodes.
client1 # [   12.254266] audit: type=1130 audit(1641234691.747:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.270963] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client1 # [   12.279031] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client1 # [   12.290067] systemd[1]: Finished Load Kernel Module configfs.
client1 # [   12.299099] audit: type=1130 audit(1641234691.792:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.309739] systemd[1]: modprobe@fuse.service: Deactivated successfully.
client1 # [   12.321746] audit: type=1131 audit(1641234691.797:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.206117] systemd[1]: Queued start job for default target Multi-User System.
client1 # [   12.333705] systemd[1]: Finished Load Kernel Module fuse.
client2 # [   12.209563] systemd[1]: Created slice Slice /system/getty.
client2 # [   12.211683] systemd[1]: Created slice Slice /system/modprobe.
client2 # [   12.213571] systemd[1]: Created slice User and Session Slice.
client1 # [   12.339630] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
client2 # [   12.215163] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client2 # [   12.217114] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
client2 # [   12.218854] systemd[1]: Reached target Local Encrypted Volumes.
client2 # [   12.220189] systemd[1]: Reached target Containers.
client2 # [   12.221261] systemd[1]: Reached target Path Units.
client2 # [   12.222538] systemd[1]: Reached target Slice Units.
client2 # [   12.223924] systemd[1]: Reached target Swaps.
client1 # [   12.354290] systemd[1]: Finished Remount Root and Kernel File Systems.
client2 # [   12.229876] systemd[1]: Listening on RPCbind Server Activation Socket.
client2 # [   12.231401] systemd[1]: Reached target RPC Port Mapper.
client1 # [   12.358124] audit: type=1130 audit(1641234691.836:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.239889] systemd[1]: Listening on Process Core Dump Socket.
client2 # [   12.242497] systemd[1]: Listening on Journal Audit Socket.
client2 # [   12.244279] systemd[1]: Listening on Journal Socket (/dev/log).
client2 # [   12.245944] systemd[1]: Listening on Journal Socket.
client2 # [   12.251108] systemd[1]: Listening on udev Control Socket.
client2 # [   12.253188] systemd[1]: Listening on udev Kernel Socket.
client2 # [   12.255719] systemd[1]: Mounting Huge Pages File System...
client2 # [   12.258102] systemd[1]: Mounting POSIX Message Queue File System...
client1 # [   12.385346] systemd[1]: Started RPC Bind.
client2 # [   12.262177] systemd[1]: Mounting Kernel Debug File System...
client2 # [   12.264241] systemd[1]: Condition check resulted in Kernel Module supporting RPCSEC_GSS being skipped.
client1 # [   12.389392] audit: type=1131 audit(1641234691.836:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.275561] systemd[1]: Starting Create List of Static Device Nodes...
client1 # [   12.410678] systemd[1]: modprobe@drm.service: Deactivated successfully.
client2 # [   12.285953] systemd[1]: Starting Load Kernel Module configfs...
client1 # [   12.415414] tun: Universal TUN/TAP device driver, 1.6
client2 # [   12.290298] systemd[1]: Starting Load Kernel Module drm...
client1 # [   12.420113] audit: type=1130 audit(1641234691.859:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.302604] systemd[1]: Starting Load Kernel Module fuse...
client2 # [   12.313784] systemd[1]: Starting mount-pstore.service...
client1 # [   12.442110] systemd[1]: Finished Load Kernel Module drm.
client1 # [   12.451497] loop: module loaded
client2 # [   12.324622] systemd[1]: Starting RPC Bind...
client2 # [   12.326264] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
client1 # [   12.456939] audit: type=1130 audit(1641234691.881:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=rpcbind comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.336057] systemd[1]: Starting Journal Service...
client1 # [   12.474130] systemd[1]: Mounting FUSE Control File System...
client2 # [   12.354406] systemd[1]: Starting Load Kernel Modules...
client1 # [   12.481032] audit: type=1130 audit(1641234691.947:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.494407] systemd[1]: Mounting Kernel Configuration File System...
client1 # [   12.503049] audit: type=1131 audit(1641234691.947:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.385961] systemd[1]: Starting Remount Root and Kernel File Systems...
client2 # [   12.388614] fuse: init (API version 7.34)
client2 # [   12.394917] Linux agpgart interface v0.103
client1 # [   12.524047] audit: type=1334 audit(1641234691.965:11): prog-id=46 op=LOAD
client1 # [   12.528539] systemd[1]: Starting Load/Save Random Seed...
client2 # [   12.409276] systemd[1]: Starting Coldplug All udev Devices...
client1 # [   12.557468] systemd[1]: Starting Create Static Device Nodes in /dev...
client2 # [   12.447284] systemd[1]: Mounted Huge Pages File System.
client2 # [   12.467463] systemd[1]: Mounted POSIX Message Queue File System.
client1 # [   12.594183] systemd[1]: Finished Load Kernel Modules.
client2 # [   12.479559] systemd[1]: Mounted Kernel Debug File System.
client1 # [   12.615067] systemd[1]: Finished Coldplug All udev Devices.
client1 # [   12.618360] systemd[1]: Mounted FUSE Control File System.
client1 # [   12.621901] systemd[1]: Mounted Kernel Configuration File System.
client1 # [   12.629197] systemd[1]: Finished Load/Save Random Seed.
client2 # [   12.506121] systemd[1]: Finished Create List of Static Device Nodes.
client2 # [   12.511034] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client1 # [   12.637806] systemd[1]: Starting Apply Kernel Variables...
client1 # [   12.645203] systemd[1]: Started Journal Service.
client2 # [   12.517395] audit: type=1130 audit(1641234691.943:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.527934] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client2 # [   12.543775] systemd[1]: Finished Load Kernel Module configfs.
client2 # [   12.551474] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
client1 # [   12.361157] systemd-modules-load[471]: Inserted module 'bridge'
client2 # [   12.556532] audit: type=1130 audit(1641234691.982:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.565637] systemd[1]: modprobe@fuse.service: Deactivated successfully.
client1 # [   12.375248] systemd-modules-load[471]: Inserted module 'macvlan'
client2 # [   12.576135] systemd[1]: Finished Load Kernel Module fuse.
client1 # [   12.383021] systemd-modules-load[471]: Inserted module 'tap'
client2 # [   12.581043] audit: type=1131 audit(1641234691.991:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.396289] systemd-modules-load[471]: Inserted module 'tun'
client1 # [   12.409308] systemd-modules-load[471]: Inserted module 'loop'
client1 # [   12.742872] systemd-journald[470]: Received client request to flush runtime journal.
client2 # [   12.613048] audit: type=1130 audit(1641234692.013:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.621473] systemd[1]: Finished Remount Root and Kernel File Systems.
client2 # [   12.636898] systemd[1]: Started RPC Bind.
client2 # [   12.649561] tun: Universal TUN/TAP device driver, 1.6
client2 # [   12.656348] audit: type=1131 audit(1641234692.013:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.667040] systemd[1]: modprobe@drm.service: Deactivated successfully.
client2 # [   12.682634] loop: module loaded
client2 # [   12.691873] systemd[1]: Finished Load Kernel Module drm.
client2 # [   12.694286] audit: type=1130 audit(1641234692.059:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.515971] systemd[1]: Starting Flush Journal to Persistent Storage...
client2 # [   12.717061] systemd[1]: Finished Load Kernel Modules.
client1 # [   12.528234] systemd[1]: Finished Create Static Device Nodes in /dev.
client2 # [   12.726076] audit: type=1130 audit(1641234692.072:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=rpcbind comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.734306] systemd[1]: Mounting FUSE Control File System...
client1 # [   12.539621] systemd[1]: Reached target Preparation for Local File Systems.
client1 # [   12.545132] systemd[1]: Reached target Local File Systems.
client1 # [   12.550021] systemd[1]: Condition check resulted in RPC security service for NFS server being skipped.
client2 # [   12.746405] audit: type=1130 audit(1641234692.128:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.753467] systemd[1]: Mounting Kernel Configuration File System...
client1 # [   12.560682] systemd[1]: Starting Rule-based Manager for Device Events and Files...
client1 # [   12.566065] systemd[1]: Finished Apply Kernel Variables.
client1 # [   12.570802] systemd[1]: Finished Flush Journal to Persistent Storage.
client1 # [   12.574125] systemd[1]: Starting Create Volatile Files and Directories...
client2 # [   12.771046] audit: type=1131 audit(1641234692.130:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   12.578942] systemd-udevd[494]: Network interface NamePolicy= disabled on kernel command line, ignoring.
client2 # [   12.779918] systemd[1]: Starting Load/Save Random Seed...
client2 # [   12.795158] audit: type=1130 audit(1641234692.149:11): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-modules-load comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client2 # [   12.806296] systemd[1]: Starting Apply Kernel Variables...
client1 # [   12.629508] systemd[1]: Finished Create Volatile Files and Directories.
client1 # [   12.634357] systemd[1]: Mounting RPC Pipe File System...
client2 # [   12.832978] systemd[1]: Starting Create Static Device Nodes in /dev...
client1 # [   12.639645] systemd[1]: Starting Rebuild Journal Catalog...
client1 # [   12.648672] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
client2 # [   12.857941] systemd[1]: Mounted FUSE Control File System.
client2 # [   12.866580] systemd[1]: Mounted Kernel Configuration File System.
client2 # [   12.880970] systemd[1]: Finished Coldplug All udev Devices.
client2 # [   12.887951] systemd[1]: Started Journal Service.
client2 # [   12.552570] systemd-modules-load[470]: Inserted module 'bridge'
client1 # [   12.719554] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
client2 # [   12.562851] systemd-modules-load[470]: Inserted module 'macvlan'
client2 # [   12.568018] systemd-modules-load[470]: Inserted module 'tap'
client2 # [   12.572920] systemd-modules-load[470]: Inserted module 'tun'
client2 # [   12.582071] systemd-modules-load[470]: Inserted module 'loop'
client2 # [   12.584872] systemd[1]: Finished Load/Save Random Seed.
client2 # [   12.592702] systemd[1]: Starting Flush Journal to Persistent Storage...
client1 # [   12.756275] systemd[1]: Started Rule-based Manager for Device Events and Files.
client1 # [   12.769287] systemd[1]: Finished Rebuild Journal Catalog.
client1 # [   12.773130] systemd[1]: Starting Update is Completed...
client1 # [   13.117101] RPC: Registered named UNIX socket transport module.
client1 # [   13.118397] RPC: Registered udp transport module.
client2 # [   12.631888] systemd[1]: Finished Apply Kernel Variables.
client1 # [   13.119497] RPC: Registered tcp transport module.
client1 # [   13.120766] RPC: Registered tcp NFSv4.1 backchannel transport module.
client2 # [   12.998459] systemd-journald[469]: Received client request to flush runtime journal.
client1 # [   12.808915] systemd[1]: Mounted RPC Pipe File System.
client1 # [   12.813307] systemd[1]: Reached target rpc_pipefs.target.
client1 # [   12.820990] systemd[1]: Condition check resulted in RPC security service for NFS client and server being skipped.
client1 # [   12.828315] systemd[1]: Reached target NFS client services.
client1 # [   12.839132] systemd[1]: Reached target Preparation for Remote File Systems.
client1 # [   12.846471] systemd[1]: Finished Update is Completed.
client2 # [   12.730941] systemd[1]: Finished Create Static Device Nodes in /dev.
client2 # [   12.735846] systemd[1]: Reached target Preparation for Local File Systems.
client2 # [   12.740373] systemd[1]: Reached target Local File Systems.
client2 # [   12.745267] systemd[1]: Condition check resulted in RPC security service for NFS server being skipped.
client2 # [   12.750476] systemd[1]: Starting Rule-based Manager for Device Events and Files...
client2 # [   12.754425] systemd[1]: Finished Flush Journal to Persistent Storage.
client2 # [   12.756188] systemd[1]: Starting Create Volatile Files and Directories...
client2 # [   12.761759] systemd-udevd[492]: Network interface NamePolicy= disabled on kernel command line, ignoring.
client1 # [   13.280877] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client1 # [   13.291825] ACPI: button: Power Button [PWRF]
client2 # [   12.829605] systemd[1]: Finished Create Volatile Files and Directories.
client2 # [   12.834146] systemd[1]: Mounting RPC Pipe File System...
client2 # [   12.841157] systemd[1]: Starting Rebuild Journal Catalog...
client2 # [   12.851469] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
client1 # [   13.352115] Floppy drive(s): fd0 is 2.88M AMI BIOS
client1 # [   13.355495] parport_pc 00:03: reported by Plug and Play ACPI
client1 # [   13.375496] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
client1 # [   13.380931] FDC 0 is a S82078B
client1 # [   13.393063] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client1 # [   13.080992] systemd-udevd[519]: Using default interface naming scheme 'v249'.
client2 # [   12.940991] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
client1 # [   13.111217] systemd-udevd[508]: Using default interface naming scheme 'v249'.
client2 # [   12.950059] systemd[1]: Started Rule-based Manager for Device Events and Files.
client2 # [   12.968776] systemd[1]: Finished Rebuild Journal Catalog.
client2 # [   12.976808] systemd[1]: Starting Update is Completed...
client1 # [   13.479537] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client1 # [   13.513045] mousedev: PS/2 mouse device common for all mice
client2 # [   13.028983] systemd[1]: Finished Update is Completed.
client2 # [   13.410157] RPC: Registered named UNIX socket transport module.
client2 # [   13.411768] RPC: Registered udp transport module.
client2 # [   13.412823] RPC: Registered tcp transport module.
client2 # [   13.413953] RPC: Registered tcp NFSv4.1 backchannel transport module.
client2 # [   13.065915] systemd[1]: Mounted RPC Pipe File System.
client2 # [   13.069594] systemd[1]: Reached target rpc_pipefs.target.
client2 # [   13.072909] systemd[1]: Condition check resulted in RPC security service for NFS client and server being skipped.
client2 # [   13.077914] systemd[1]: Reached target NFS client services.
client2 # [   13.080988] systemd[1]: Reached target Preparation for Remote File Systems.
client1 # [   13.586563] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
client1 # [   13.588573] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client1 # [   13.288573] systemd[1]: Found device /dev/ttyS0.
client1 # [   13.297060] systemd[1]: Found device Virtio network device.
client1 # [   13.636245] powernow_k8: Power state transitions not supported
client1 # [   13.652517] EDAC MC: Ver: 3.0.0
client2 # [   13.551629] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client2 # [   13.557180] ACPI: button: Power Button [PWRF]
client1 # [   13.690102] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client1 # [   13.713897] Console: switching to colour dummy device 80x25
client1 # [   13.384040] systemd[1]: Found device /dev/hvc0.
client1 # [   13.725217] [drm] Found bochs VGA, ID 0xb0c5.
client1 # [   13.726290] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client2 # [   13.616438] parport_pc 00:03: reported by Plug and Play ACPI
client1 # [   13.748045] [drm] Found EDID data blob.
client1 # [   13.754948] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
client2 # [   13.634779] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
client2 # [   13.647176] Floppy drive(s): fd0 is 2.88M AMI BIOS
client2 # [   13.661507] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client2 # [   13.671374] FDC 0 is a S82078B
client2 # [   13.329774] systemd-udevd[503]: Using default interface naming scheme 'v249'.
client2 # [   13.359079] systemd-udevd[504]: Using default interface naming scheme 'v249'.
client2 # [   13.754319] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client2 # [   13.798097] mousedev: PS/2 mouse device common for all mice
client1 # [   13.765729] fbcon: bochs-drmdrmfb (fb0) is primary device
client2 # [   13.508426] systemd[1]: Found device /dev/ttyS0.
client2 # [   13.530614] systemd[1]: Found device Virtio network device.
client2 # [   13.905687] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
client2 # [   13.907853] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client1 # [   13.901579] ppdev: user-space parallel port driver
client1 # [   13.945833] Console: switching to colour frame buffer device 128x48
client1 # [   14.047123] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
client2 # [   13.924029] powernow_k8: Power state transitions not supported
client2 # [   13.945253] EDAC MC: Ver: 3.0.0
client2 # [   13.956642] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client2 # [   13.984043] Console: switching to colour dummy device 80x25
client2 # [   13.991748] [drm] Found bochs VGA, ID 0xb0c5.
client2 # [   13.992912] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client2 # [   13.638110] systemd[1]: Found device /dev/hvc0.
client2 # [   14.017345] [drm] Found EDID data blob.
client2 # [   14.026433] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
client2 # [   14.037892] fbcon: bochs-drmdrmfb (fb0) is primary device
client2 # [   14.168386] ppdev: user-space parallel port driver
client2 # [   14.214254] Console: switching to colour frame buffer device 128x48
client2 # [   14.313337] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
client1 # [   14.287219] 4nfa84faaf8p2jp7rvjdzrlz1xx853zy-mount-pstore.sh[476]: Persistent Storage backend was not registered in time.
client1 # [   14.294406] systemd[1]: Finished mount-pstore.service.
client1 # [   14.297884] systemd[1]: Condition check resulted in Platform Persistent Storage Archival being skipped.
client1 # [   14.315072] systemd[1]: Reached target System Initialization.
client1 # [   14.330169] systemd[1]: Started Daily Cleanup of Temporary Directories.
client1 # [   14.347981] systemd[1]: Reached target Timer Units.
client1 # connecting to host...
client1 # [   14.376794] systemd[1]: Listening on D-Bus System Message Bus Socket.
client1 # [   14.420941] rc3cl9rb7b0ixpn92cywg42dlcgqmq65-audit-disable[556]: No rules
client1 # [   14.431795] dhcpcd[555]: dhcpcd-9.4.1 starting
client1 # [   14.435367] systemd[1]: Listening on Nix Daemon Socket.
client1 # [   14.447015] dhcpcd[566]: dev: loaded udev
client1 # [   14.453192] systemd[1]: Reached target Socket Units.[   14.783656] 8021q: 802.1Q VLAN Support v1.8
client1 # 
client1 # [   14.470633] nscd[572]: 572 monitoring file `/etc/passwd` (1)
client1 # [   14.473928] systemd[1]: Reached target Basic System.
client1 # [   14.476504] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.478364] systemd[1]: Starting Kernel Auditing...
client1 # [   14.487159] nscd[572]: 572 monitoring file `/etc/group` (3)
client1 # [   14.492100] systemd[1]: Started backdoor.service.
client1 # [   14.494695] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.497531] systemd[1]: Starting DHCP Client...
client1 # [   14.502154] nscd[572]: 572 monitoring file `/etc/hosts` (4)
client1 # [   14.505665] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   14.510887] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.515532] systemd[1]: Started Reset console on configuration changes.
client1 # [   14.519503] nscd[572]: 572 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
client1 # [   14.523707] systemd[1]: Starting resolvconf update...
client1 # [   14.530148] nscd[572]: 572 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
client1 # [   14.533583] systemd[1]: Finished Kernel Auditing.
client1 # [   14.534629] nscd[572]: 572 monitoring file `/etc/services` (5)
client1 # [   14.540015] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.544530] nscd[572]: 572 monitoring file `/etc/netgroup` (6)
client1 # [   14.555923] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.572968] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
client1 # [   14.611072] nscd[572]: 572 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   14.613679] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.614965] nscd[572]: 572 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   14.621268] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.638335] nscd[572]: 572 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   14.646566] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   14.673122] nscd[572]: 572 monitoring file `/etc/nsswitch.conf` (7)
client2 # [   14.568348] 4nfa84faaf8p2jp7rvjdzrlz1xx853zy-mount-pstore.sh[475]: Persistent Storage backend was not registered in time.
client2 # [   14.580772] systemd[1]: Finished mount-pstore.service.
client2 # [   14.583102] systemd[1]: Condition check resulted in Platform Persistent Storage Archival being skipped.
client2 # [   14.587223] systemd[1]: Reached target System Initialization.
client2 # [   14.589981] systemd[1]: Started Daily Cleanup of Temporary Directories.
client2 # [   14.597000] systemd[1]: Reached target Timer Units.
client2 # [   14.610156] systemd[1]: Listening on D-Bus System Message Bus Socket.
client2 # [   14.623373] systemd[1]: Listening on Nix Daemon Socket.
client2 # [   14.631739] systemd[1]: Reached target Socket Units.
client2 # [   14.645972] systemd[1]: Reached target Basic System.
client1: connected to guest root shell
client2 # [   14.658935] systemd[1]: Starting Kernel Auditing...
client1 # [   14.702093] systemd[1]: Started Name Service Cache Daemon.
client2 # [   14.666447] systemd[1]: Started backdoor.service.
client2 # [   14.681866] systemd[1]: Starting DHCP Client...
client2 # [   14.683653] systemd[1]: Starting Name Service Cache Daemon...
client1 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
client1 # sh: no job control in this shell
client2 # [   14.700433] systemd[1]: Started Reset console on configuration changes.
client2 # [   14.708246] systemd[1]: Starting resolvconf update...
client1: (connecting took 16.95 seconds)
(finished: waiting for the VM to finish booting, in 17.01 seconds)
client2 # connecting to host...
client2 # [   14.750967] nscd[558]: 558 monitoring file `/etc/passwd` (1)
client2 # [   14.761621] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   14.764067] rc3cl9rb7b0ixpn92cywg42dlcgqmq65-audit-disable[557]: No rules
client1 # [   15.213616] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client2 # [   14.769255] nscd[558]: 558 monitoring file `/etc/group` (3)
client2 # [   14.779223] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   14.782963] nscd[558]: 558 monitoring file `/etc/hosts` (4)
client2 # [   14.785254] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   14.798381] nscd[558]: 558 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory
client2 # [   14.803966] nscd[558]: 558 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory
client2 # [   14.809099] nscd[558]: 558 monitoring file `/etc/services` (5)
client2 # [   14.812416] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   14.813966] nscd[558]: 558 monitoring file `/etc/netgroup` (6)
client2 # [   14.818772] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   14.820410] dhcpcd[553]: dhcpcd-9.4.1 starting
client2 # [   14.824031] systemd[1]: Finished Kernel Auditing.
client2 # [   14.833419] dhcpcd[566]: dev: loaded udev
client1 # [   14.827752] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   15.066727] systemd[1]: Reached target Host and Network Name Lookups.
client2 # [   15.279614] 8021q: 802.1Q VLAN Support v1.8
client1 # [   15.085954] nscd[572]: 572 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   15.100000] systemd[1]: Reached target User and Group Name Lookups.
client1 # [   15.110631] nscd[572]: 572 monitoring directory `/etc` (2)
client1 # [   15.112878] systemd[1]: Starting User Login Management...
client1 # [   15.116845] systemd[1]: Stopping Name Service Cache Daemon...
client2 # [   14.992636] nscd[558]: 558 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   15.148830] systemd[1]: nscd.service: Deactivated successfully.[   15.481644] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
client1 # 
client2 # [   14.995651] nscd[558]: 558 monitoring directory `/etc` (2)
client1 # [   15.494496] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
client2 # [   15.010380] nscd[558]: 558 monitoring file `/etc/nsswitch.conf` (7)
client2 # [   15.012781] nscd[558]: 558 monitoring directory `/etc` (2)
client1 # [   15.498057] cfg80211: failed to load regulatory.db
client2 # [   15.015936] nscd[558]: 558 monitoring file `/etc/nsswitch.conf` (7)
client2 # [   15.019707] nscd[558]: 558 monitoring directory `/etc` (2)
client1 # [   15.185844] systemd[1]: Stopped Name Service Cache Daemon.
client2 # [   15.027945] nscd[558]: 558 monitoring file `/etc/nsswitch.conf` (7)
client2 # [   15.032706] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   15.035220] nscd[558]: 558 monitoring file `/etc/nsswitch.conf` (7)
client1 # [   15.195827] systemd[1]: Starting Name Service Cache Daemon...
client2 # [   15.037539] nscd[558]: 558 monitoring directory `/etc` (2)
client2 # [   15.071885] systemd[1]: Started Name Service Cache Daemon.
client2 # [   15.083999] systemd[1]: Reached target Host and Network Name Lookups.
client2 # [   15.099172] systemd[1]: Reached target User and Group Name Lookups.
client2 # [   15.111432] systemd[1]: Starting User Login Management...
client2 # [   15.146182] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
client1 # [   15.325732] systemd[1]: Finished resolvconf update.
client1 # [   15.336020] systemd[1]: Reached target Preparation for Network.
client1 # [   15.341650] systemd[1]: Reached target All Network Interfaces (deprecated).
client1 # [   15.346992] nscd[638]: 638 monitoring file `/etc/passwd` (1)
client1 # [   15.349838] systemd[1]: Starting Address configuration of eth1...
client1 # [   15.355795] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.384315] nscd[638]: 638 monitoring file `/etc/group` (3)
client1 # [   15.416851] nscd[638]: 638 monitoring directory `/etc` (2)
client2 # [   15.265269] systemd[1]: Stopping Name Service Cache Daemon...
client1 # [   15.430869] systemd-logind[610]: New seat seat0.
client1 # [   15.445211] nscd[638]: 638 monitoring file `/etc/hosts` (4)
client2 # [   15.287298] systemd[1]: nscd.service: Deactivated successfully.
client1 # [   15.452855] systemd[1]: Started D-Bus System Message Bus.
client2 # [   15.294471] systemd[1]: Stopped Name Service Cache Daemon.
client1 # [   15.462822] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.468064] systemd-logind[610]: Watching system buttons on /dev/input/event2 (Power Button)
client2 # [   15.310219] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   15.473181] nscd[638]: 638 monitoring file `/etc/resolv.conf` (5)
client2 # [   15.673705] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client1 # [   15.477340] systemd-logind[610]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
client1 # [   15.483732] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.485287] systemd-logind[610]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
client1 # [   15.489489] nscd[638]: 638 monitoring file `/etc/services` (6)
client1 # [   15.497222] systemd[1]: Started Name Service Cache Daemon.
client1 # [   15.498746] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.503230] nscd[638]: 638 monitoring file `/etc/netgroup` (7)
client1 # [   15.505346] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.509737] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   15.516469] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.521084] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   15.526035] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.532504] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   15.538172] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.541028] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   15.546923] nscd[638]: 638 monitoring directory `/etc` (2)
client1 # [   15.552185] nscd[638]: 638 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   15.560161] nscd[638]: 638 monitoring directory `/etc` (2)
client2 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
client2 # sh: no job control in this shell
client2 # [   15.418033] nscd[623]: 623 monitoring file `/etc/passwd` (1)
client2 # [   15.420691] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.423587] nscd[623]: 623 monitoring file `/etc/group` (3)
client2 # [   15.434784] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.439445] nscd[623]: 623 monitoring file `/etc/hosts` (4)
client2 # [   15.445419] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.450998] nscd[623]: 623 monitoring file `/etc/resolv.conf` (5)
client2 # [   15.455278] nscd[623]: 623 monitoring directory `/etc` (2)
client1 # [   15.990670] 8021q: adding VLAN 0 to HW filter on device eth0
client1 # [   15.672164] dhcpcd[566]: eth0: waiting for carrier
client1 # [   15.677139] dhcpcd[566]: eth0: carrier acquired
client1 # [   16.051461] 8021q: adding VLAN 0 to HW filter on device eth1
client1 # [   15.729828] dhcpcd[566]: DUID 00:01:00:01:29:65:fd:87:52:54:00:12:34:56
client1 # [   15.734120] dhcpcd[566]: eth0: IAID 00:12:34:56
client1 # [   15.739875] dhcpcd[566]: eth0: adding address fe80::5054:ff:fe12:3456
client2 # [   15.589622] nscd[623]: 623 monitoring file `/etc/services` (6)
client2 # [   15.596604] nscd[623]: 623 monitoring directory `/etc` (2)
client1 # [   15.765234] network-addresses-eth1-start[639]: adding address 192.168.1.1/24... done
client1 # [   15.845933] systemd[1]: Finished Address configuration of eth1.
client1 # [   15.851432] systemd[1]: Starting Networking Setup...
client1 # [   15.906890] dbus-daemon[640]: dbus[640]: Unknown username "systemd-timesync" in message bus configuration file
client2 # [   15.598036] systemd[1]: Finished resolvconf update.
client2 # [   15.751194] nscd[623]: 623 monitoring file `/etc/netgroup` (7)
client2 # [   15.754236] systemd[1]: Reached target Preparation for Network.
client2 # [   15.771086] nscd[623]: 623 monitoring directory `/etc` (2)[   16.134561] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
client2 # 
client2 # [   15.795909] systemd[1]: Reached target All Network Interfaces (deprecated).
client2 # [   15.801246] nscd[623]: 623 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   15.808377] systemd[1]: Starting Address configuration of eth1...
client2 # [   15.811003] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.813062] systemd[1]: Started Name Service Cache Daemon.
client2 # [   15.818159] nscd[623]: 623 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   15.823993] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.826231] nscd[623]: 623 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   15.828079] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.829619] nscd[623]: 623 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   15.832060] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.834909] nscd[623]: 623 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   15.837554] nscd[623]: 623 monitoring directory `/etc` (2)
client2 # [   15.849079] systemd-logind[607]: New seat seat0.
client2 # [   16.215400] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
client2 # [   16.215420] cfg80211: failed to load regulatory.db
client2 # [   15.866674] systemd[1]: Started D-Bus System Message Bus.
client2 # [   15.883208] systemd-logind[607]: Watching system buttons on /dev/input/event2 (Power Button)
client2 # [   15.898807] systemd-logind[607]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
client1 # [   16.073897] dbus-daemon[640]: [system] Successfully activated service 'org.freedesktop.systemd1'
client1 # [   16.076981] systemd[1]: Started User Login Management.
client2 # [   15.915883] systemd-logind[607]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
client2 # [   16.425721] 8021q: adding VLAN 0 to HW filter on device eth1
client2 # [   16.105649] network-addresses-eth1-start[626]: adding address 192.168.1.2/24... done
client1 # [   16.297486] systemd[1]: Finished Networking Setup.
client1 # [   16.304811] systemd[1]: Starting Extra networking commands....
client2 # [   16.522215] 8021q: adding VLAN 0 to HW filter on device eth0
client2 # [   16.168034] dhcpcd[566]: eth0: waiting for carrier
client2 # [   16.172760] dhcpcd[566]: eth0: carrier acquired
client1 # [   16.368454] systemd[1]: Finished Extra networking commands..
client2 # [   16.215835] systemd[1]: Finished Address configuration of eth1.
client1 # [   16.379256] systemd[1]: Reached target Network.
client2 # [   16.223423] systemd[1]: Starting Networking Setup...
client2 # [   16.240895] dhcpcd[566]: DUID 00:01:00:01:29:65:fd:88:52:54:00:12:34:56
client2 # [   16.246773] dhcpcd[566]: eth0: IAID 00:12:34:56
client2 # [   16.248466] dhcpcd[566]: eth0: adding address fe80::5054:ff:fe12:3456
client2 # [   16.348648] dbus-daemon[644]: dbus[644]: Unknown username "systemd-timesync" in message bus configuration file
client1 # [   16.518810] dhcpcd[566]: eth0: soliciting an IPv6 router
client2 # [   16.459005] dhcpcd[566]: eth0: soliciting an IPv6 router
client2 # [   16.544954] systemd[1]: Started User Login Management.
client2 # [   16.548007] dbus-daemon[644]: [system] Successfully activated service 'org.freedesktop.systemd1'
client2 # [   16.704902] systemd[1]: Finished Networking Setup.
client2 # [   16.715058] systemd[1]: Starting Extra networking commands....
client2 # [   16.754982] systemd[1]: Finished Extra networking commands..
client2 # [   16.764179] systemd[1]: Reached target Network.
client1 # [   17.153306] dhcpcd[566]: eth0: Router Advertisement from fe80::2
client1 # [   17.156097] dhcpcd[566]: eth0: adding address fec0::5054:ff:fe12:3456/64
client1 # [   17.157937] dhcpcd[566]: eth0: adding route to fec0::/64
client1 # [   17.159566] dhcpcd[566]: eth0: adding default route via fe80::2
client1 # [   17.204737] dhcpcd[566]: eth0: soliciting a DHCP lease
client1 # [   17.584371] NET: Registered PF_PACKET protocol family
client1 # [   17.268347] dhcpcd[566]: eth0: offered 10.0.2.15 from 10.0.2.2
client1 # [   17.271690] dhcpcd[566]: eth0: leased 10.0.2.15 for 86400 seconds
client1 # [   17.277032] dhcpcd[566]: eth0: adding route to 10.0.2.0/24
client1 # [   17.281075] dhcpcd[566]: eth0: adding default route via 10.0.2.2
client2 # [   17.175145] dhcpcd[566]: eth0: soliciting a DHCP lease
client2 # [   17.611661] NET: Registered PF_PACKET protocol family
client2 # [   17.260335] dhcpcd[566]: eth0: offered 10.0.2.15 from 10.0.2.2
client2 # [   17.264280] dhcpcd[566]: eth0: leased 10.0.2.15 for 86400 seconds
client2 # [   17.267285] dhcpcd[566]: eth0: adding route to 10.0.2.0/24
client2 # [   17.270242] dhcpcd[566]: eth0: adding default route via 10.0.2.2
client1 # [   17.611619] nscd[638]: 638 monitored file `/etc/resolv.conf` was written to
client1 # [   17.693118] systemd[1]: Stopping Name Service Cache Daemon...
client1 # [   17.706442] systemd[1]: nscd.service: Deactivated successfully.
client1 # [   17.717802] systemd[1]: Stopped Name Service Cache Daemon.
client1 # [   17.729062] systemd[1]: Starting Name Service Cache Daemon...
client2 # [   17.584621] nscd[623]: 623 monitored file `/etc/resolv.conf` was written to
client1 # [   17.797129] nscd[775]: 775 monitoring file `/etc/passwd` (1)
client1 # [   17.798490] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.800338] nscd[775]: 775 monitoring file `/etc/group` (3)
client1 # [   17.802208] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.805706] nscd[775]: 775 monitoring file `/etc/hosts` (4)
client1 # [   17.813630] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.817988] nscd[775]: 775 monitoring file `/etc/resolv.conf` (5)
client1 # [   17.823364] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.828059] nscd[775]: 775 monitoring file `/etc/services` (6)
client1 # [   17.829827] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.832100] nscd[775]: 775 monitoring file `/etc/netgroup` (7)
client1 # [   17.835092] nscd[775]: 775 monitoring directory `/etc` (2)
client2 # [   17.691239] systemd[1]: Stopping Name Service Cache Daemon...
client1 # [   17.855766] nscd[775]: 775 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   17.862147] nscd[775]: 775 monitoring directory `/etc` (2)
client2 # [   17.702245] systemd[1]: nscd.service: Deactivated successfully.
client1 # [   17.865375] nscd[775]: 775 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.708695] systemd[1]: Stopped Name Service Cache Daemon.
client1 # [   17.879576] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.893029] nscd[775]: 775 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   17.897261] systemd[1]: Started Name Service Cache Daemon.
client1 # [   17.899051] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.902107] nscd[775]: 775 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.726119] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   17.904666] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.907649] nscd[775]: 775 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   17.909582] nscd[775]: 775 monitoring directory `/etc` (2)
client1 # [   17.938717] dhcpcd[555]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
client1 # [   17.942511] dhcpcd[555]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
client1 # [   17.947260] dhcpcd[555]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
client1 # [   17.968679] systemd[1]: Started DHCP Client.
client1 # [   17.971799] systemd[1]: Reached target Network is Online.
client1 # [   17.975823] systemd[1]: Mounting /data...
client1 # [   17.981751] systemd[1]: Starting Notify NFS peers of a restart...
client2 # [   17.852489] nscd[748]: 748 monitoring file `/etc/passwd` (1)
client2 # [   17.854130] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.856262] nscd[748]: 748 monitoring file `/etc/group` (3)
client2 # [   17.858782] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.862069] nscd[748]: 748 monitoring file `/etc/hosts` (4)
client2 # [   17.864469] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.866787] nscd[748]: 748 monitoring file `/etc/resolv.conf` (5)
client2 # [   17.868959] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.872055] nscd[748]: 748 monitoring file `/etc/services` (6)
client2 # [   17.875241] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.878718] nscd[748]: 748 monitoring file `/etc/netgroup` (7)
client2 # [   17.880825] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.891976] nscd[748]: 748 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.894017] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.896754] nscd[748]: 748 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.898858] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.900668] nscd[748]: 748 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.902164] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.904052] nscd[748]: 748 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.906457] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.909802] nscd[748]: 748 monitoring file `/etc/nsswitch.conf` (8)
client2 # [   17.912773] nscd[748]: 748 monitoring directory `/etc` (2)
client2 # [   17.922106] systemd[1]: Started Name Service Cache Daemon.
client2 # [   17.956256] dhcpcd[553]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
client2 # [   17.963129] dhcpcd[553]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
client2 # [   17.968729] dhcpcd[553]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
client1 # [   18.134594] sm-notify[789]: Version 2.5.1 starting
client1 # [   18.136938] sm-notify[789]: Failed to open sm: No such file or directory
client1 # [   18.139816] sm-notify[789]: Failed to open directory sm.bak: No such file or directory
client1 # [   18.149152] systemd[1]: Started Notify NFS peers of a restart.
client2 # [   18.005611] dhcpcd[566]: eth0: Router Advertisement from fe80::2
client2 # [   18.009025] systemd[1]: Started DHCP Client.
client2 # [   18.013102] dhcpcd[566]: eth0: adding address fec0::5054:ff:fe12:3456/64
client2 # [   18.017947] systemd[1]: Reached target Network is Online.
client2 # [   18.040267] dhcpcd[566]: eth0: adding route to fec0::/64
client2 # [   18.044686] systemd[1]: Mounting /data...
client2 # [   18.046807] dhcpcd[566]: eth0: adding default route via fe80::2
client2 # [   18.050734] systemd[1]: Starting Notify NFS peers of a restart...
client2 # [   18.115873] sm-notify[762]: Version 2.5.1 starting
client2 # [   18.130360] sm-notify[762]: Failed to open sm: No such file or directory
client2 # [   18.134042] systemd[1]: Started Notify NFS peers of a restart.
client2 # [   18.136297] sm-notify[762]: Failed to open directory sm.bak: No such file or directory
client1 # [   18.373083] systemd[1]: Starting NFS status monitor for NFSv2/3 locking....
client1 # [   18.516542] rpc.statd[805]: Version 2.5.1 starting
client1 # [   18.518030] rpc.statd[805]: Flags: TI-RPC
client1 # [   18.527987] rpc.statd[805]: Initializing NSM state
client1 # [   18.546522] rpc.statd[805]: Running as root.  chown /var/lib/nfs to choose different user
client1 # [   18.607756] systemd[1]: Started NFS status monitor for NFSv2/3 locking..
client2 # [   18.467197] systemd[1]: Starting NFS status monitor for NFSv2/3 locking....
client1 # [   18.733702] mount[806]: Created symlink /run/systemd/system/remote-fs.target → /nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/example/systemd/system/remote-fs.target.
client1 # [   18.737753] mount[806]: Created symlink /run/systemd/system/remote-fs.target.wants/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client1 # [   18.741771] mount[806]: Created symlink /run/systemd/system/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client1 # [   18.749186] systemd[1]: Reloading.
client2 # [   18.650672] rpc.statd[774]: Version 2.5.1 starting
client2 # [   18.651914] rpc.statd[774]: Flags: TI-RPC
client2 # [   18.664301] rpc.statd[774]: Initializing NSM state
client2 # [   18.685021] rpc.statd[774]: Running as root.  chown /var/lib/nfs to choose different user
client2 # [   18.763655] systemd[1]: Started NFS status monitor for NFSv2/3 locking..
client1 # [   19.338870] systemd-fstab-generator[815]: Checking was requested for "nix-store", but it is not a device.
client1 # [   19.354868] systemd-fstab-generator[815]: Checking was requested for "shared", but it is not a device.
client1 # [   19.360787] systemd-fstab-generator[815]: Checking was requested for "xchg", but it is not a device.
client2 # [   18.910775] mount[775]: Created symlink /run/systemd/system/remote-fs.target → /nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/example/systemd/system/remote-fs.target.
client2 # [   18.914134] mount[775]: Created symlink /run/systemd/system/remote-fs.target.wants/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client2 # [   18.919033] mount[775]: Created symlink /run/systemd/system/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client2 # [   18.925326] systemd[1]: Reloading.
client2 # [   19.640308] systemd-fstab-generator[783]: Checking was requested for "nix-store", but it is not a device.
client2 # [   19.660807] systemd-fstab-generator[783]: Checking was requested for "shared", but it is not a device.
client2 # [   19.665469] systemd-fstab-generator[783]: Checking was requested for "xchg", but it is not a device.
client1 # [   20.883211] FS-Cache: Netfs 'nfs' registered for caching
server # [   33.899042] rpc.mountd[796]: authenticated mount request from 192.168.1.1:782 for /data (/data)
server # [   33.912184] rpc.mountd[796]: can't open /var/lib/nfs/rmtab for writing
client1 # [   20.677211] systemd[1]: Mounted /data.
client1 # [   20.679670] systemd[1]: Reached target Remote File Systems.
client1 # [   20.683203] systemd[1]: Starting Permit User Sessions...
client1 # [   20.757485] systemd[1]: Finished Permit User Sessions.
client1 # [   20.760860] systemd[1]: Started Getty on tty1.
client1 # [   20.763247] systemd[1]: Reached target Login Prompts.
client2 # [   20.985123] FS-Cache: Netfs 'nfs' registered for caching
client1 # [   20.766756] systemd[1]: Reached target Multi-User System.
client1 # [   20.858917] systemd[1]: Startup finished in 9.876s (kernel) + 10.888s (userspace) = 20.764s.
server # [   34.143850] rpc.mountd[796]: authenticated mount request from 192.168.1.2:779 for /data (/data)
client2 # [   20.752296] systemd[1]: Mounted /data.
client2 # [   20.754537] systemd[1]: Reached target Remote File Systems.
client2 # [   20.758399] systemd[1]: Starting Permit User Sessions...
client2 # [   20.806600] systemd[1]: Finished Permit User Sessions.
client2 # [   20.810402] systemd[1]: Started Getty on tty1.
client2 # [   20.812967] systemd[1]: Reached target Login Prompts.
client2 # [   20.906043] systemd[1]: Reached target Multi-User System.
client2 # [   20.907562] systemd[1]: Startup finished in 9.801s (kernel) + 11.014s (userspace) = 20.815s.
(finished: waiting for unit data.mount, in 23.63 seconds)
client1: must succeed: echo bla > /data/foo
(finished: must succeed: echo bla > /data/foo, in 0.02 seconds)
server: must succeed: test -e /data/foo
(finished: must succeed: test -e /data/foo, in 0.02 seconds)
client2: waiting for unit data.mount
client2: waiting for the VM to finish booting
client2: connected to guest root shell
client2: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
(finished: waiting for unit data.mount, in 0.11 seconds)
client2: must succeed: echo bla > /data/bar
(finished: must succeed: echo bla > /data/bar, in 0.03 seconds)
server: must succeed: test -e /data/bar
(finished: must succeed: test -e /data/bar, in 0.02 seconds)
restarting 'nfs-server' works correctly
server: must succeed: systemctl restart nfs-server
server # [   35.032759] systemd[1]: Condition check resulted in Kernel Module supporting RPCSEC_GSS being skipped.
server # [   35.048488] systemd[1]: Stopping NFS server and services...
server # [   35.211461] nfsd: last server has exited, flushing export cache
server # [   35.127954] systemd[1]: nfs-server.service: Deactivated successfully.
server # [   35.173335] systemd[1]: Stopped NFS server and services.
server # [   35.177022] rpc.mountd[796]: Caught signal 15, un-registering and exiting.
server # [   35.180848] systemd[1]: nfs-server.service: Consumed 14ms CPU time, received 5.1K IP traffic, sent 5.1K IP traffic.
server # [   35.190632] systemd[1]: Stopping NFSv4 ID-name mapping service...
server # [   35.194700] systemd[1]: Stopping NFS Mount Daemon...
server # [   35.201754] systemd[1]: Condition check resulted in RPC security service for NFS client and server being skipped.
server # [   35.205598] rpc.idmapd[851]: Setting log level to 0
server # [   35.209477] systemd[1]: Condition check resulted in RPC security service for NFS server being skipped.
server # [   35.213520] systemd[1]: nfs-idmapd.service: Deactivated successfully.
server # [   35.216985] systemd[1]: Stopped NFSv4 ID-name mapping service.
server # [   35.219383] systemd[1]: Starting NFSv4 ID-name mapping service...
server # [   35.222941] systemd[1]: nfs-mountd.service: Deactivated successfully.
server # [   35.227684] systemd[1]: Stopped NFS Mount Daemon.
server # [   35.235061] systemd[1]: nfs-mountd.service: Consumed 21ms CPU time, received 488B IP traffic, sent 360B IP traffic.
server # [   35.241838] systemd[1]: Starting NFS Mount Daemon...
server # [   35.244567] systemd[1]: Started NFSv4 ID-name mapping service.
server # [   35.314181] systemd[1]: Started NFS Mount Daemon.
server # [   35.380634] rpc.mountd[857]: Version 2.5.1 starting
server # [   35.384999] systemd[1]: Starting NFS server and services...
server # [   35.633833] NFSD: Using nfsdcld client tracking operations.
server # [   35.634990] NFSD: no clients to reclaim, skipping NFSv4 grace period (net f0000098)
server # [   35.552734] systemd[1]: Finished NFS server and services.
(finished: must succeed: systemctl restart nfs-server, in 0.58 seconds)
client2: must succeed: echo bla >> /data/bar
(finished: must succeed: echo bla >> /data/bar, in 0.03 seconds)
(finished: restarting 'nfs-server' works correctly, in 0.61 seconds)
can get a lock
client2: must succeed: time flock -n -s /data/lock true
client2 # 
client2 # real  0m56.314s
client2 # user  0m0.003s
client2 # sys   0m0.006s
(finished: must succeed: time flock -n -s /data/lock true, in 56.32 seconds)
(finished: can get a lock, in 56.32 seconds)
client 2 fails to acquire lock held by client 1
client1: must succeed: flock -x /data/lock -c 'touch locked; sleep 100000' >&2 &
(finished: must succeed: flock -x /data/lock -c 'touch locked; sleep 100000' >&2 &, in 0.06 seconds)
client1: waiting for file ‘locked‘
(finished: waiting for file ‘locked‘, in 0.22 seconds)
client2: must fail: flock -n -s /data/lock true
(finished: must fail: flock -n -s /data/lock true, in 0.03 seconds)
(finished: client 2 fails to acquire lock held by client 1, in 0.31 seconds)
client 2 obtains lock after resetting client 1
client2: must succeed: flock -x /data/lock -c 'echo acquired; touch locked; sleep 100000' >&2 &
(finished: must succeed: flock -x /data/lock -c 'echo acquired; touch locked; sleep 100000' >&2 &, in 0.07 seconds)
client1: forced crash
client1: sending monitor command: quit
client1: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.01 seconds)
(finished: sending monitor command: quit, in 0.01 seconds)
client1: waiting for the VM to power off
(finished: waiting for the VM to power off, in 0.07 seconds)
client1: starting vm
client1: waiting for monitor prompt
(finished: waiting for monitor prompt, in 0.00 seconds)
client1: QEMU running (pid 130)
client2: waiting for file ‘locked‘
client1 # cSeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)
client1 # 
client1 # 
client1 # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF8EDE0+3FEEEDE0 CA00
client1 # Press Ctrl-B to configure iPXE (PCI 00:03.0)...
client1 # 
client1 # 
client1 # 
client1 # 
client1 # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF8EDE0 3FEEEDE0 CB00
client1 # Press Ctrl-B to configure iPXE (PCI 00:09.0)...
client1 # 
client1 # 
client1 # Booting from ROM...
client1 # Probing EDD (edd=off to disable)... ock[    0.000000] Linux version 5.15.12 (nixbld@localhost) (gcc (GCC) 10.3.0, GNU ld (GNU Binutils) 2.35.2) #1-NixOS SMP Wed Dec 29 11:29:03 UTC 2021
client1 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git/init regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration console=ttyS0
client1 # [    0.000000] x86/fpu: x87 FPU will use FXSAVE
client1 # [    0.000000] signal: max sigframe size: 1440
client1 # [    0.000000] BIOS-provided physical RAM map:
client1 # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
client1 # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable
client1 # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
client1 # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
client1 # [    0.000000] NX (Execute Disable) protection: active
client1 # [    0.000000] SMBIOS 2.8 present.
client1 # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
client1 # [    0.000000] Hypervisor detected: KVM
client1 # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00
client1 # [    0.000000] kvm-clock: cpu 0, msr 3bd82001, primary cpu clock
client1 # [    0.000001] kvm-clock: using sched offset of 450558894 cycles
client1 # [    0.000003] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
client1 # [    0.000006] tsc: Detected 3593.248 MHz processor
client1 # [    0.000734] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000
client1 # [    0.000785] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT
client1 # [    0.002961] found SMP MP-table at [mem 0x000f5a60-0x000f5a6f]
client1 # [    0.003069] RAMDISK: [mem 0x3ead0000-0x3ffcffff]
client1 # [    0.003080] ACPI: Early table checksum verification disabled
client1 # [    0.003084] ACPI: RSDP 0x00000000000F5880 000014 (v00 BOCHS )
client1 # [    0.003091] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003097] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003102] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003105] ACPI: FACS 0x000000003FFE0000 000040
client1 # [    0.003107] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003110] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003113] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)
client1 # [    0.003115] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b]
client1 # [    0.003117] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7]
client1 # [    0.003118] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f]
client1 # [    0.003119] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3]
client1 # [    0.003120] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b]
client1 # [    0.003121] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943]
client1 # [    0.003500] No NUMA configuration found
client1 # [    0.003503] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff]
client1 # [    0.003507] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff]
client1 # [    0.003526] Zone ranges:
client1 # [    0.003527]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
client1 # [    0.003535]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff]
client1 # [    0.003536]   Normal   empty
client1 # [    0.003538]   Device   empty
client1 # [    0.003539] Movable zone start for each node
client1 # [    0.003540] Early memory node ranges
client1 # [    0.003540]   node   0: [mem 0x0000000000001000-0x000000000009efff]
client1 # [    0.003542]   node   0: [mem 0x0000000000100000-0x000000003ffdafff]
client1 # [    0.003545] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff]
client1 # [    0.003788] On node 0, zone DMA: 1 pages in unavailable ranges
client1 # [    0.003808] On node 0, zone DMA: 97 pages in unavailable ranges
client1 # [    0.006610] On node 0, zone DMA32: 37 pages in unavailable ranges
client1 # [    0.007369] ACPI: PM-Timer IO Port: 0x608
client1 # [    0.007383] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
client1 # [    0.007412] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
client1 # [    0.007416] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
client1 # [    0.007417] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
client1 # [    0.007420] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
client1 # [    0.007421] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
client1 # [    0.007422] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
client1 # [    0.007425] ACPI: Using ACPI (MADT) for SMP configuration information
client1 # [    0.007426] ACPI: HPET id: 0x8086a201 base: 0xfed00000
client1 # [    0.007435] smpboot: Allowing 1 CPUs, 0 hotplug CPUs
client1 # [    0.007462] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
client1 # [    0.007465] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
client1 # [    0.007466] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
client1 # [    0.007467] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
client1 # [    0.007469] [mem 0x40000000-0xfeffbfff] available for PCI devices
client1 # [    0.007471] Booting paravirtualized kernel on KVM
client1 # [    0.007474] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
client1 # [    0.010859] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
client1 # [    0.011165] percpu: Embedded 55 pages/cpu s186456 r8192 d30632 u2097152
client1 # [    0.011197] kvm-guest: stealtime: cpu 0, msr 3d81c080
client1 # [    0.011201] kvm-guest: PV spinlocks disabled, no host support
client1 # [    0.011205] Built 1 zonelists, mobility grouping on.  Total pages: 257755
client1 # [    0.011207] Policy zone: DMA32
client1 # [    0.011209] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git/init regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration console=ttyS0
client1 # [    0.011262] Unknown kernel command line parameters "regInfo=/nix/store/5kfm5a1f7fh4q5n3ws7yxh4hzr9ps0ix-closure-info/registration", will be passed to user space.
client1 # [    0.011285] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)
client1 # [    0.011331] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)
client1 # [    0.011357] mem auto-init: stack:off, heap alloc:off, heap free:off
client1 # [    0.013613] Memory: 974596K/1048036K available (12295K kernel code, 2264K rwdata, 6216K rodata, 1760K init, 2684K bss, 73180K reserved, 0K cma-reserved)
client1 # [    0.013660] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
client1 # [    0.013669] ftrace: allocating 34890 entries in 137 pages
client1 # [    0.023469] ftrace: allocated 137 pages with 3 groups
client1 # [    0.023800] rcu: Hierarchical RCU implementation.
client1 # [    0.023802] rcu:   RCU event tracing is enabled.
client1 # [    0.023803] rcu:   RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
client1 # [    0.023805]        Trampoline variant of Tasks RCU enabled.
client1 # [    0.023806]        Rude variant of Tasks RCU enabled.
client1 # [    0.023807]        Tracing variant of Tasks RCU enabled.
client1 # [    0.023807] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
client1 # [    0.023808] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
client1 # [    0.027340] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
client1 # [    0.027645] random: get_random_bytes called from start_kernel+0x4b0/0x680 with crng_init=0
client1 # [    0.032975] Console: colour VGA+ 80x25
client1 # [    0.318851] printk: console [ttyS0] enabled
client1 # [    0.320598] ACPI: Core revision 20210730
client1 # [    0.322470] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns
client1 # [    0.326393] APIC: Switch to symmetric I/O mode setup
client1 # [    0.328735] x2apic enabled
client1 # [    0.330142] Switched APIC routing to physical x2apic.
client1 # [    0.334908] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1
client1 # [    0.340179] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client1 # [    0.348826] Calibrating delay loop (skipped) preset value.. 7186.49 BogoMIPS (lpj=3593248)
client1 # [    0.349828] pid_max: default: 32768 minimum: 301
client1 # [    0.350851] LSM: Security Framework initializing
client1 # [    0.351842] Yama: becoming mindful.
client1 # [    0.352837] SELinux:  Initializing.
client1 # [    0.353846] LSM support for eBPF active
client1 # [    0.354842] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client1 # [    0.355832] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)
client1 # [    0.359352] process: using AMD E400 aware idle routine
client1 # [    0.359831] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127
client1 # [    0.360826] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0
client1 # [    0.361832] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
client1 # [    0.362826] Spectre V2 : Mitigation: Full AMD retpoline
client1 # [    0.363825] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
client1 # [    0.380627] Freeing SMP alternatives memory: 32K
client1 # [    0.483900] smpboot: CPU0: AMD QEMU Virtual CPU version 2.5+ (family: 0xf, model: 0x6b, stepping: 0x1)
client1 # [    0.484989] Performance Events: AMD PMU driver.
client1 # [    0.485826] ... version:                0
client1 # [    0.486824] ... bit width:              48
client1 # [    0.487823] ... generic registers:      4
client1 # [    0.488823] ... value mask:             0000ffffffffffff
client1 # [    0.489824] ... max period:             00007fffffffffff
client1 # [    0.490823] ... fixed-purpose events:   0
client1 # [    0.491823] ... event mask:             000000000000000f
client1 # [    0.492930] rcu: Hierarchical SRCU implementation.
client1 # [    0.494149] smp: Bringing up secondary CPUs ...
client1 # [    0.494826] smp: Brought up 1 node, 1 CPU
client1 # [    0.495823] smpboot: Max logical packages: 1
client1 # [    0.496824] smpboot: Total of 1 processors activated (7186.49 BogoMIPS)
client1 # [    0.498079] devtmpfs: initialized
client1 # [    0.498869] x86/mm: Memory block size: 128MB
client1 # [    0.500048] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
client1 # [    0.500827] futex hash table entries: 256 (order: 2, 16384 bytes, linear)
client1 # [    0.501901] pinctrl core: initialized pinctrl subsystem
client1 # [    0.503241] NET: Registered PF_NETLINK/PF_ROUTE protocol family
client1 # [    0.503902] audit: initializing netlink subsys (disabled)
client1 # [    0.505883] thermal_sys: Registered thermal governor 'bang_bang'
client1 # [    0.505884] thermal_sys: Registered thermal governor 'step_wise'
client1 # [    0.506824] thermal_sys: Registered thermal governor 'user_space'
client1 # [    0.507834] cpuidle: using governor menu
client1 # [    0.509834] audit: type=2000 audit(1641234760.096:1): state=initialized audit_enabled=0 res=1
client1 # [    0.510953] ACPI: bus type PCI registered
client1 # [    0.511823] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
client1 # [    0.512984] PCI: Using configuration type 1 for base access
client1 # [    0.515347] Kprobes globally optimized
client1 # [    0.515941] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
client1 # [    0.517279] ACPI: Added _OSI(Module Device)
client1 # [    0.517831] ACPI: Added _OSI(Processor Device)
client1 # [    0.518824] ACPI: Added _OSI(3.0 _SCP Extensions)
client1 # [    0.519833] ACPI: Added _OSI(Processor Aggregator Device)
client1 # [    0.520838] ACPI: Added _OSI(Linux-Dell-Video)
client1 # [    0.521860] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
client1 # [    0.522834] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)
client1 # [    0.524286] ACPI: 1 ACPI AML tables successfully acquired and loaded
client1 # [    0.526827] ACPI: Interpreter enabled
client1 # [    0.527761] ACPI: PM: (supports S0 S3 S4 S5)
client1 # [    0.527824] ACPI: Using IOAPIC for interrupt routing
client1 # [    0.528847] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
client1 # [    0.529955] ACPI: Enabled 2 GPEs in block 00 to 0F
client1 # [    0.532941] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
client1 # [    0.533828] acpi PNP0A03:00: _OSC: OS supports [ASPM ClockPM Segments MSI HPX-Type3]
client1 # [    0.534837] acpi PNP0A03:00: fail to add MMCONFIG information, can't access extended PCI configuration space under this bridge.
client1 # [    0.535974] acpiphp: Slot [3] registered
client1 # [    0.536855] acpiphp: Slot [4] registered
client1 # [    0.537851] acpiphp: Slot [5] registered
client1 # [    0.538852] acpiphp: Slot [6] registered
client1 # [    0.539854] acpiphp: Slot [7] registered
client1 # [    0.540849] acpiphp: Slot [8] registered
client1 # [    0.541849] acpiphp: Slot [9] registered
client1 # [    0.542851] acpiphp: Slot [10] registered
client1 # [    0.543854] acpiphp: Slot [11] registered
client1 # [    0.544850] acpiphp: Slot [12] registered
client1 # [    0.545851] acpiphp: Slot [13] registered
client1 # [    0.546853] acpiphp: Slot [14] registered
client1 # [    0.547849] acpiphp: Slot [15] registered
client1 # [    0.548851] acpiphp: Slot [16] registered
client1 # [    0.549850] acpiphp: Slot [17] registered
client1 # [    0.550858] acpiphp: Slot [18] registered
client1 # [    0.551849] acpiphp: Slot [19] registered
client1 # [    0.552849] acpiphp: Slot [20] registered
client1 # [    0.553848] acpiphp: Slot [21] registered
client1 # [    0.554853] acpiphp: Slot [22] registered
client1 # [    0.555853] acpiphp: Slot [23] registered
client1 # [    0.556850] acpiphp: Slot [24] registered
client1 # [    0.557854] acpiphp: Slot [25] registered
client1 # [    0.558851] acpiphp: Slot [26] registered
client1 # [    0.559848] acpiphp: Slot [27] registered
client1 # [    0.560848] acpiphp: Slot [28] registered
client1 # [    0.561852] acpiphp: Slot [29] registered
client1 # [    0.562851] acpiphp: Slot [30] registered
client1 # [    0.563853] acpiphp: Slot [31] registered
client1 # [    0.564841] PCI host bridge to bus 0000:00
client1 # [    0.565826] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
client1 # [    0.566826] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
client1 # [    0.567833] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
client1 # [    0.568826] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window]
client1 # [    0.569831] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window]
client1 # [    0.570827] pci_bus 0000:00: root bus resource [bus 00-ff]
client1 # [    0.571961] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000
client1 # [    0.574058] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100
client1 # [    0.575642] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180
client1 # [    0.579826] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef]
client1 # [    0.582862] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7]
client1 # [    0.583825] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6]
client1 # [    0.584825] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177]
client1 # [    0.585824] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376]
client1 # [    0.588102] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300
client1 # [    0.591826] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f]
client1 # [    0.595062] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000
client1 # [    0.597185] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI
client1 # [    0.597937] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB
client1 # [    0.601379] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000
client1 # [    0.604829] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref]
client1 # [    0.608826] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff]
client1 # [    0.617827] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref]
client1 # [    0.620148] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000
client1 # [    0.622827] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f]
client1 # [    0.624825] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff]
client1 # [    0.631555] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
client1 # [    0.633824] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref]
client1 # [    0.636617] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00
client1 # [    0.637826] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f]
client1 # [    0.643276] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref]
client1 # [    0.646263] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200
client1 # [    0.648826] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf]
client1 # [    0.650825] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff]
client1 # [    0.658827] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref]
client1 # [    0.663428] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200
client1 # [    0.665428] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f]
client1 # [    0.666828] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff]
client1 # [    0.672827] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref]
client1 # [    0.677171] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200
client1 # [    0.679399] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f]
client1 # [    0.680831] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff]
client1 # [    0.685826] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref]
client1 # [    0.689798] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000
client1 # [    0.692830] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f]
client1 # [    0.695830] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff]
client1 # [    0.703675] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref]
client1 # [    0.709836] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000
client1 # [    0.712827] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf]
client1 # [    0.715827] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff]
client1 # [    0.722827] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref]
client1 # [    0.725825] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref]
client1 # [    0.728519] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000
client1 # [    0.731204] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff]
client1 # [    0.734585] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref]
client1 # [    0.741542] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000
client1 # [    0.743826] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff]
client1 # [    0.747832] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff]
client1 # [    0.752830] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref]
client1 # [    0.758881] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00
client1 # [    0.760826] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df]
client1 # [    0.765624] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref]
client1 # [    0.769779] ACPI: PCI: Interrupt link LNKA configured for IRQ 10
client1 # [    0.769954] ACPI: PCI: Interrupt link LNKB configured for IRQ 10
client1 # [    0.770943] ACPI: PCI: Interrupt link LNKC configured for IRQ 11
client1 # [    0.771942] ACPI: PCI: Interrupt link LNKD configured for IRQ 11
client1 # [    0.772902] ACPI: PCI: Interrupt link LNKS configured for IRQ 9
client1 # [    0.773990] iommu: Default domain type: Translated
client1 # [    0.774824] iommu: DMA domain TLB invalidation policy: lazy mode
client1 # [    0.775912] pci 0000:00:02.0: vgaarb: setting as boot VGA device
client1 # [    0.776821] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
client1 # [    0.776829] pci 0000:00:02.0: vgaarb: bridge control possible
client1 # [    0.777823] vgaarb: loaded
client1 # [    0.779588] NetLabel: Initializing
client1 # [    0.779823] NetLabel:  domain hash size = 128
client1 # [    0.780823] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
client1 # [    0.781843] NetLabel:  unlabeled traffic allowed by default
client1 # [    0.782824] PCI: Using ACPI for IRQ routing
client1 # [    0.784193] hpet: 3 channels of 0 reserved for per-cpu timers
client1 # [    0.784841] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
client1 # [    0.785823] hpet0: 3 comparators, 64-bit 100.000000 MHz counter
client1 # [    0.789876] clocksource: Switched to clocksource kvm-clock
client1 # [    0.803846] VFS: Disk quotas dquot_6.6.0
client1 # [    0.805121] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
client1 # [    0.816517] pnp: PnP ACPI init
client1 # [    0.818084] pnp: PnP ACPI: found 6 devices
client1 # [    0.825048] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
client1 # [    0.828129] NET: Registered PF_INET protocol family
client1 # [    0.830012] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)
client1 # [    0.832666] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)
client1 # [    0.834557] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)
client1 # [    0.836620] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)
client1 # [    0.838340] TCP: Hash tables configured (established 8192 bind 8192)
client1 # [    0.839873] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)
client1 # [    0.841549] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    0.843034] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)
client1 # [    0.845547] NET: Registered PF_UNIX/PF_LOCAL protocol family
client1 # [    0.846705] NET: Registered PF_XDP protocol family
client1 # [    0.847659] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
client1 # [    0.848865] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
client1 # [    0.850161] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
client1 # [    0.851653] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window]
client1 # [    0.853047] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window]
client1 # [    0.854468] pci 0000:00:01.0: PIIX3: Enabling Passive Release
client1 # [    0.855666] pci 0000:00:00.0: Limiting direct PCI/PCI transfers
client1 # [    0.856869] pci 0000:00:01.0: Activating ISA DMA hang workarounds
client1 # [    0.871808] ACPI: \_SB_.LNKD: Enabled at IRQ 11
client1 # [    0.901448] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x710 took 42175 usecs
client1 # [    0.904960] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
client1 # [    0.908833] PCI: CLS 0 bytes, default 64
client1 # [    0.910964] Trying to unpack rootfs image as initramfs...
client1 # [    0.914574] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x33cb68e6ea4, max_idle_ns: 440795288133 ns
client1 # [    0.922036] Initialise system trusted keyrings
client1 # [    0.926972] workingset: timestamp_bits=40 max_order=18 bucket_order=0
client1 # [    0.930015] zbud: loaded
client1 # [    0.931076] Key type asymmetric registered
client1 # [    0.931995] Asymmetric key parser 'x509' registered
client1 # [    0.937105] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
client1 # [    0.941313] io scheduler mq-deadline registered
client1 # [    0.942322] io scheduler kyber registered
client1 # [    0.947018] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
client1 # [    0.948641] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
client1 # [    0.953209] drop_monitor: Initializing network drop monitor service
client1 # [    0.956214] NET: Registered PF_INET6 protocol family
client1 # [    1.136094] Freeing initrd memory: 21504K
client1 # [    1.137266] Segment Routing with IPv6
client1 # [    1.138216] In-situ OAM (IOAM) with IPv6
client1 # [    1.139303] IPI shorthand broadcast: enabled
client1 # [    1.140169] sched_clock: Marking stable (823951234, 316196582)->(1374717116, -234569300)
client1 # [    1.141985] registered taskstats version 1
client1 # [    1.143048] Loading compiled-in X.509 certificates
client1 # [    1.143998] zswap: loaded using pool lzo/zbud
client1 # [    1.145106] Key type ._fscrypt registered
client1 # [    1.146661] Key type .fscrypt registered
client1 # [    1.148412] Key type fscrypt-provisioning registered
client1 # [    1.152576] Freeing unused kernel image (initmem) memory: 1760K
client1 # [    1.156040] Write protecting the kernel read-only data: 22528k
client1 # [    1.160342] Freeing unused kernel image (text/rodata gap) memory: 2040K
client1 # [    1.163788] Freeing unused kernel image (rodata/data gap) memory: 1976K
client1 # [    1.166628] Run /init as init process
client1 # 
client1 # <<< NixOS Stage 1 >>>
client1 # 
client1 # loading module virtio_balloon...
client1 # loading module virtio_console...
client1 # loading module virtio_rng...
client1 # loading module dm_mod...
client1 # [    1.226642] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com
client1 # running udev...
client1 # Starting version 249.5
client1 # [    1.276583] rtc_cmos 00:05: RTC can wake from S4
client1 # [    1.300788] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
client1 # [    1.312915] rtc_cmos 00:05: registered as rtc0
client1 # [    1.321880] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs
client1 # [    1.329787] serio: i8042 KBD port at 0x60,0x64 irq 1
client1 # [    1.343846] serio: i8042 AUX port at 0x60,0x64 irq 12
client1 # [    1.355383] SCSI subsystem initialized
client1 # [    1.368440] ACPI: bus type USB registered
client1 # [    1.377872] usbcore: registered new interface driver usbfs
client1 # [    1.383347] ACPI: \_SB_.LNKC: Enabled at IRQ 10
client1 # [    1.389865] usbcore: registered new interface driver hub
client1 # [    1.399871] usbcore: registered new device driver usb
client1 # [    1.428385] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver
client1 # [    1.439880] scsi host0: ata_piix
client1 # [    1.444468] uhci_hcd: USB Universal Host Controller Interface driver
client1 # [    1.450884] scsi host1: ata_piix
client1 # [    1.452408] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14
client1 # [    1.455504] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15
client1 # [    1.468989] random: fast init done
client1 # [    1.472929] random: crng init done
client1 # [    1.526965] uhci_hcd 0000:00:01.2: UHCI Host Controller
client1 # [    1.529350] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1
client1 # [    1.534092] ACPI: \_SB_.LNKA: Enabled at IRQ 10
client1 # [    1.539964] uhci_hcd 0000:00:01.2: detected 2 ports
client1 # [    1.546238] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100
client1 # [    1.552564] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15
client1 # [    1.558231] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
client1 # [    1.564585] usb usb1: Product: UHCI Host Controller
client1 # [    1.569038] usb usb1: Manufacturer: Linux 5.15.12 uhci_hcd
client1 # [    1.574739] usb usb1: SerialNumber: 0000:00:01.2
client1 # [    1.600232] ACPI: \_SB_.LNKB: Enabled at IRQ 11
client1 # [    1.608516] hub 1-0:1.0: USB hub found
client1 # [    1.615048] hub 1-0:1.0: 2 ports detected
client1 # [    1.618281] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
client1 # [    1.624795] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
client1 # [    1.791676] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
client1 # [    1.818200] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)
client1 # [    1.830630] 9pnet: Installing 9P2000 support
client1 # [    1.849871] usb 1-1: new full-speed USB device number 2 using uhci_hcd
client1 # [    1.872261] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
client1 # [    1.873647] cdrom: Uniform CD-ROM driver Revision: 3.20
client1 # [    2.023295] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
client1 # [    2.025873] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
client1 # [    2.028112] usb 1-1: Product: QEMU USB Tablet
client1 # [    2.031054] usb 1-1: Manufacturer: QEMU
client1 # [    2.034241] usb 1-1: SerialNumber: 28754-0000:00:01.2-1
client1 # [    2.074516] hid: raw HID events driver (C) Jiri Kosina
client1 # [    2.086532] usbcore: registered new interface driver usbhid
client1 # [    2.088576] usbhid: USB HID core driver
client1 # [    2.095906] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
client1 # [    2.100962] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0
client1 # kbd_mode: KDSKBMODE: Inappropriate ioctl for device
client1 # %Gstarting device mapper and LVM...
client1 # [    2.147383] clocksource: Switched to clocksource acpi_pm
client1 # checking /dev/vda...
client1 # fsck (busybox 1.34.1)
client1 # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda
client1 # /dev/vda: recovering journal
client1 # /dev/vda: clean, 250/65536 files, 17283/262144 blocks
client1 # mounting /dev/vda on /...
client1 # [    2.312676] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.
client1 # mounting nix-store on /nix/.ro-store...
client1 # [    2.337894] FS-Cache: Loaded
client1 # [    2.344209] 9p: Installing v9fs 9p2000 file system support
client1 # [    2.346087] FS-Cache: Netfs '9p' registered for caching
client1 # mounting tmpfs on /nix/.rw-store...
client1 # mounting shared on /tmp/shared...
client1 # mounting xchg on /tmp/xchg...
client1 # mounting overlay filesystem on /nix/store...
client1 # 
client1 # <<< NixOS Stage 2 >>>
client1 # 
client1 # [    2.773300] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client1 # [    2.785605] booting system configuration /nix/store/aa69f4d0z61gh70p39p9j6ydvm1c9bi7-nixos-system-client1-22.05pre-git
client1 # running activation script...
client1 # setting up /etc...
client1 # starting systemd...
client1 # [    8.016324] systemd[1]: Inserted module 'autofs4'
client1 # [    8.098802] systemd[1]: systemd 249.5 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
client1 # [    8.109520] systemd[1]: Detected virtualization kvm.
client1 # [    8.114364] systemd[1]: Detected architecture x86-64.
client1 # [    8.461082] systemd-fstab-generator[438]: Checking was requested for "nix-store", but it is not a device.
client1 # [    8.468044] systemd-fstab-generator[438]: Checking was requested for "shared", but it is not a device.
client1 # [    8.470939] systemd-fstab-generator[438]: Checking was requested for "xchg", but it is not a device.
client1 # [    9.526389] systemd[1]: Queued start job for default target Multi-User System.
client1 # [    9.529446] systemd[1]: Created slice Slice /system/getty.
client1 # [    9.539590] systemd[1]: Created slice Slice /system/modprobe.
client1 # [    9.545944] systemd[1]: Created slice User and Session Slice.
client1 # [    9.548648] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client1 # [    9.556152] systemd[1]: Started Forward Password Requests to Wall Directory Watch.
client1 # [    9.561190] systemd[1]: Reached target Local Encrypted Volumes.
client1 # [    9.563903] systemd[1]: Reached target Containers.
client1 # [    9.566136] systemd[1]: Reached target Path Units.
client1 # [    9.571672] systemd[1]: Reached target Slice Units.
client1 # [    9.573939] systemd[1]: Reached target Swaps.
client1 # [    9.579985] systemd[1]: Listening on RPCbind Server Activation Socket.
client1 # [    9.582992] systemd[1]: Reached target RPC Port Mapper.
client1 # [    9.591515] systemd[1]: Listening on Process Core Dump Socket.
client1 # [    9.596462] systemd[1]: Listening on Journal Audit Socket.
client1 # [    9.599396] systemd[1]: Listening on Journal Socket (/dev/log).
client1 # [    9.602215] systemd[1]: Listening on Journal Socket.
client1 # [    9.610053] systemd[1]: Listening on udev Control Socket.
client1 # [    9.613351] systemd[1]: Listening on udev Kernel Socket.
client1 # [    9.616766] systemd[1]: Mounting Huge Pages File System...
client1 # [    9.621069] systemd[1]: Mounting POSIX Message Queue File System...
client1 # [    9.633523] systemd[1]: Mounting Kernel Debug File System...
client1 # [    9.652136] systemd[1]: Condition check resulted in Kernel Module supporting RPCSEC_GSS being skipped.
client1 # [    9.663695] systemd[1]: Starting Create List of Static Device Nodes...
client1 # [    9.668425] systemd[1]: Starting Load Kernel Module configfs...
client1 # [    9.677569] systemd[1]: Starting Load Kernel Module drm...
client1 # [    9.693418] systemd[1]: Starting Load Kernel Module fuse...
client1 # [    9.697499] systemd[1]: Starting mount-pstore.service...
client1 # [    9.706158] systemd[1]: Starting RPC Bind...
client1 # [    9.708108] systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
client1 # [    9.716964] systemd[1]: Starting Journal Service...
client1 # [    9.731925] systemd[1]: Starting Load Kernel Modules...
client1 # [    9.741887] systemd[1]: Starting Remount Root and Kernel File Systems...
client1 # [    9.750641] systemd[1]: Starting Coldplug All udev Devices...
client1 # [    9.771177] systemd[1]: Mounted Huge Pages File System.
client1 # [    9.778470] systemd[1]: Mounted POSIX Message Queue File System.
client1 # [    9.780244] systemd[1]: Mounted Kernel Debug File System.
client1 # [    9.786322] systemd[1]: Finished Create List of Static Device Nodes.
client1 # [    9.788697] systemd[1]: modprobe@configfs.service: Deactivated successfully.
client1 # [    9.795336] systemd[1]: Finished Load Kernel Module configfs.
client1 # [    9.817903] fuse: init (API version 7.34)
client1 # [    9.828345] systemd[1]: Mounting Kernel Configuration File System...
client1 # [    9.836042] systemd[1]: Starting Create Static Device Nodes in /dev...
client1 # [    9.887859] systemd[1]: modprobe@fuse.service: Deactivated successfully.
client1 # [    9.894936] systemd[1]: Finished Load Kernel Module fuse.
client1 # [    9.897599] systemd[1]: Mounting FUSE Control File System...
client1 # [    9.920028] Linux agpgart interface v0.103
client1 # [   10.000297] systemd[1]: Mounted Kernel Configuration File System.
client1 # [   10.072010] systemd[1]: Mounted FUSE Control File System.
client1 # [   10.276430] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
client1 # [   10.301444] systemd[1]: modprobe@drm.service: Deactivated successfully.
client1 # [   10.325214] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
client1 # [   10.334112] systemd[1]: Finished Load Kernel Module drm.
client1 # [   10.340476] audit: type=1130 audit(1641234769.192:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   10.357084] systemd[1]: Finished Remount Root and Kernel File Systems.
client1 # [   10.366777] audit: type=1131 audit(1641234769.206:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   10.382572] systemd[1]: Starting Load/Save Random Seed...
client1 # [   10.392777] audit: type=1130 audit(1641234769.212:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   10.416188] audit: type=1334 audit(1641234769.227:5): prog-id=52 op=LOAD
client1 # [   10.425754] systemd[1]: Started Journal Service.
client1 # [   10.427331] audit: type=1334 audit(1641234769.228:6): prog-id=53 op=LOAD
client1 # [   10.114709] systemd-modules-load[460]: Inserted module 'bridge'[   10.436630] audit: type=1130 audit(1641234769.282:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # 
client1 # [   10.457520] tun: Universal TUN/TAP device driver, 1.6
client1 # [   10.151754] systemd-modules-load[460]: Inserted module 'macvlan'[   10.476942] audit: type=1334 audit(1641234769.282:8): prog-id=54 op=LOAD
client1 # 
client1 # [   10.492537] audit: type=1334 audit(1641234769.282:9): prog-id=55 op=LOAD
client1 # [   10.218374] systemd-modules-load[460]: Inserted module 'tap'[   10.542605] loop: module loaded
client1 # 
client1 # [   10.566906] systemd-journald[459]: Received client request to flush runtime journal.
client1 # [   10.570391] audit: type=1130 audit(1641234769.301:10): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-tmpfiles-setup-dev comm="systemd" exe="/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
client1 # [   10.602854] audit: type=1334 audit(1641234769.304:11): prog-id=56 op=LOAD
client1 # [   10.612518] systemd-journald[459]: File /var/log/journal/b319590458ed4cffae98779afe10309c/system.journal corrupted or uncleanly shut down, renaming and replacing.
client1 # [   10.441378] systemd[1]: Starting Flush Journal to Persistent Storage...
client1 # [   10.453307] systemd[1]: Finished Create Static Device Nodes in /dev.
client1 # [   10.466476] systemd[1]: Reached target Preparation for Local File Systems.
client1 # [   10.477285] systemd[1]: Reached target Local File Systems.
client1 # [   10.488279] systemd[1]: Condition check resulted in RPC security service for NFS server being skipped.
client1 # [   10.500113] systemd-modules-load[460]: Inserted module 'tun'
client1 # [   10.508006] systemd[1]: Starting Rule-based Manager for Device Events and Files...
client1 # [   10.509923] systemd[1]: Finished Load/Save Random Seed.
client1 # [   10.516624] systemd-modules-load[460]: Inserted module 'loop'
client1 # [   10.522751] systemd[1]: Finished Load Kernel Modules.
client1 # [   10.528166] systemd[1]: Starting Apply Kernel Variables...
client1 # [   10.538541] systemd[1]: Started RPC Bind.
client1 # [   10.550296] systemd[1]: Finished Coldplug All udev Devices.
client1 # [   10.556560] systemd-udevd[475]: Network interface NamePolicy= disabled on kernel command line, ignoring.
client1 # [   10.564396] systemd[1]: Finished Flush Journal to Persistent Storage.
client1 # [   10.577256] systemd[1]: Starting Create Volatile Files and Directories...
client1 # [   10.596864] systemd[1]: Finished Apply Kernel Variables.
client1 # [   10.631029] systemd[1]: Finished Create Volatile Files and Directories.
client1 # [   10.642473] systemd[1]: Mounting RPC Pipe File System...
client1 # [   10.653146] systemd[1]: Condition check resulted in Rebuild Journal Catalog being skipped.
client1 # [   10.655075] systemd[1]: Condition check resulted in Update is Completed being skipped.
client1 # [   10.656557] systemd[1]: Starting Record System Boot/Shutdown in UTMP...
client1 # [   10.686177] systemd[1]: Started Rule-based Manager for Device Events and Files.
client1 # [   10.728295] systemd[1]: Finished Record System Boot/Shutdown in UTMP.
client1 # [   11.116837] RPC: Registered named UNIX socket transport module.
client1 # [   11.118319] RPC: Registered udp transport module.
client1 # [   11.123385] RPC: Registered tcp transport module.
client1 # [   11.124557] RPC: Registered tcp NFSv4.1 backchannel transport module.
client1 # [   10.823426] systemd[1]: Mounted RPC Pipe File System.
client1 # [   10.825549] systemd[1]: Reached target rpc_pipefs.target.
client1 # [   10.827160] systemd[1]: Condition check resulted in RPC security service for NFS client and server being skipped.
client1 # [   10.843916] systemd[1]: Reached target NFS client services.
client1 # [   10.847199] systemd[1]: Reached target Preparation for Remote File Systems.
client1 # [   11.335290] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
client1 # [   11.341599] ACPI: button: Power Button [PWRF]
client1 # [   11.371492] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0
client1 # [   11.457484] Floppy drive(s): fd0 is 2.88M AMI BIOS
client1 # [   11.467248] parport_pc 00:03: reported by Plug and Play ACPI
client1 # [   11.475146] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)]
client1 # [   11.481258] FDC 0 is a S82078B
client1 # [   11.186531] systemd-udevd[503]: Using default interface naming scheme 'v249'.
client1 # [   11.210792] systemd-udevd[490]: Using default interface naming scheme 'v249'.
client1 # [   11.560176] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
client1 # [   11.636158] mousedev: PS/2 mouse device common for all mice
client1 # [   11.358055] systemd[1]: Found device /dev/ttyS0.
client1 # [   11.731854] powernow_k8: Power state transitions not supported
client1 # [   11.740947] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
client1 # [   11.754151] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
client1 # [   11.762447] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
client1 # [   11.764762] Console: switching to colour dummy device 80x25
client1 # [   11.795792] EDAC MC: Ver: 3.0.0
client1 # [   11.487174] systemd[1]: Found device /dev/hvc0.
client1 # [   11.815687] [drm] Found bochs VGA, ID 0xb0c5.
client1 # [   11.820692] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
client1 # [   11.531880] systemd[1]: Found device Virtio network device.
client1 # [   11.889197] [drm] Found EDID data blob.
client1 # [   11.902085] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
client1 # [   11.945426] fbcon: bochs-drmdrmfb (fb0) is primary device
client1 # [   12.078746] ppdev: user-space parallel port driver
client1 # [   12.124338] Console: switching to colour frame buffer device 128x48
client1 # [   12.246030] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
client1 # [   12.734902] 4nfa84faaf8p2jp7rvjdzrlz1xx853zy-mount-pstore.sh[466]: Persistent Storage backend was not registered in time.
client1 # [   12.744430] systemd[1]: Finished mount-pstore.service.
client1 # [   12.746518] systemd[1]: Condition check resulted in Platform Persistent Storage Archival being skipped.
client1 # [   12.753618] systemd[1]: Reached target System Initialization.
client1 # [   12.762214] systemd[1]: Started Daily Cleanup of Temporary Directories.
client1 # [   12.775819] systemd[1]: Reached target Timer Units.
client1 # [   12.778374] systemd[1]: Listening on D-Bus System Message Bus Socket.
client1 # [   12.783433] systemd[1]: Listening on Nix Daemon Socket.
client1 # [   12.795036] systemd[1]: Reached target Socket Units.
client1 # connecting to host...
client1 # [   12.980879] systemd[1]: Reached target Basic System.
client1 # [   13.157322] systemd[1]: Starting Kernel Auditing...
client1 # [   13.166279] rc3cl9rb7b0ixpn92cywg42dlcgqmq65-audit-disable[544]: No rules
client1 # [   13.168056] dhcpcd[545]: dhcpcd-9.4.1 starting
client1 # [   13.176611] systemd[1]: Started backdoor.service.
client1 # [   13.185812] nscd[560]: 560 monitoring file `/etc/passwd` (1)
client1 # [   13.190073] systemd[1]: Starting DHCP Client...
client1 # [   13.191536] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.194331] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   13.205328] nscd[560]: 560 monitoring file `/etc/group` (3)
client1 # [   13.207455] systemd[1]: Started Reset console on configuration changes.
client1 # [   13.213252] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.223295] systemd[1]: Starting resolvconf update...
client1 # [   13.230517] nscd[560]: 560 monitoring file `/etc/hosts` (4)
client1 # [   13.237828] systemd[1]: Finished Kernel Auditing.
client1 # [   13.242568] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.244189] nscd[560]: 560 monitoring file `/etc/resolv.conf` (5)
client1 # [   13.247859] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.249177] nscd[560]: 560 monitoring file `/etc/services` (6)
client1 # [   13.255115] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.256289] nscd[560]: 560 monitoring file `/etc/netgroup` (7)
client1 # [   13.262428] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.263829] dhcpcd[557]: dev: loaded udev
client1 # [   13.264817] dhcpcd[557]: DUID 00:01:00:01:29:65:fd:87:52:54:00:12:34:56
client1 # [   13.648265] 8021q: 802.1Q VLAN Support v1.8
client1 # [   13.435624] nscd[560]: 560 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   13.442530] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.462153] nscd[560]: 560 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   13.475738] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
client1 # [   13.509331] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.517214] systemd[1]: Started Name Service Cache Daemon.
client1 # [   13.568978] nscd[560]: 560 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   13.585265] systemd[1]: Reached target Host and Network Name Lookups.
client1 # [   13.603186] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.627376] systemd[1]: Reached target User and Group Name Lookups.
client1 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
client1 # [   13.656282] nscd[560]: 560 monitoring file `/etc/nsswitch.conf` (8)
client1 # sh: no job control in this shell
client1 # [   13.676871] systemd[1]: Starting User Login Management...
client1 # [   13.701199] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.793528] nscd[560]: 560 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   13.810344] nscd[560]: 560 monitoring directory `/etc` (2)
client1 # [   13.819424] nscd[560]: 560 monitored file `/etc/resolv.conf` was written to
client1 # [   14.184398] cfg80211: Loading compiled-in X.509 certificates for regulatory database
client1 # [   13.899030] systemd[1]: Stopping Name Service Cache Daemon...
client1 # [   13.911193] systemd[1]: nscd.service: Deactivated successfully.
client1 # [   13.918095] systemd[1]: Stopped Name Service Cache Daemon.
client1 # [   13.932801] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   14.303288] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
client1 # [   14.312817] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
client1 # [   14.312824] cfg80211: failed to load regulatory.db
client1 # [   13.982569] systemd[1]: Started D-Bus System Message Bus.
client1 # [   14.129181] systemd-logind[584]: New seat seat0.
client1 # [   14.139869] nscd[624]: 624 monitoring file `/etc/passwd` (1)
client1 # [   14.156476] systemd[1]: Finished resolvconf update.
client1 # [   14.170551] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.188472] systemd[1]: Reached target Preparation for Network.
client1 # [   14.525330] 8021q: adding VLAN 0 to HW filter on device eth1
client1 # [   14.214222] nscd[624]: 624 monitoring file `/etc/group` (3)[   14.535622] 8021q: adding VLAN 0 to HW filter on device eth0
client1 # 
client1 # [   14.242832] systemd[1]: Reached target All Network Interfaces (deprecated).
client1 # [   14.266984] network-addresses-eth1-start[623]: adding address 192.168.1.1/24... done
client1 # [   14.285286] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.295587] dbus-daemon[616]: dbus[616]: Unknown username "systemd-timesync" in message bus configuration file
client1 # [   14.309368] systemd-logind[584]: Watching system buttons on /dev/input/event2 (Power Button)
client1 # [   14.326230] nscd[624]: 624 monitoring file `/etc/hosts` (4)
client1 # [   14.331503] systemd-logind[584]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
client1 # [   14.340527] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.345958] systemd-logind[584]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
client1 # [   14.355336] nscd[624]: 624 monitoring file `/etc/resolv.conf` (5)
client1 # [   14.358679] systemd[1]: Starting Address configuration of eth1...
client1 # [   14.369760] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.372929] systemd[1]: Started Name Service Cache Daemon.
client1 # [   14.374665] nscd[624]: 624 monitoring file `/etc/services` (6)
client1 # [   14.397853] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.400377] nscd[624]: 624 monitoring file `/etc/netgroup` (7)
client1 # [   14.414454] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.431477] nscd[624]: 624 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   14.435443] systemd[1]: Finished Address configuration of eth1.
client1 # [   14.438160] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.448783] systemd[1]: Starting Networking Setup...
client1 # [   14.459201] nscd[624]: 624 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   14.464967] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.470928] nscd[624]: 624 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   14.504952] nscd[624]: 624 monitoring directory `/etc` (2)[   14.855643] NET: Registered PF_PACKET protocol family
client1 # 
client1 # [   14.551231] nscd[624]: 624 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   14.560695] systemd[1]: Started User Login Management.
client1 # [   14.580167] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.591198] nscd[624]: 624 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   14.605341] nscd[624]: 624 monitoring directory `/etc` (2)
client1 # [   14.611761] dhcpcd[557]: eth0: waiting for carrier
client1 # [   14.615731] dhcpcd[557]: eth0: carrier acquired
client1 # [   14.620980] dhcpcd[557]: eth0: IAID 00:12:34:56
client1 # [   14.627433] dhcpcd[557]: eth0: adding address fe80::5054:ff:fe12:3456
client1 # [   14.636849] dhcpcd[557]: eth0: rebinding lease of 10.0.2.15
client1 # [   14.643060] dbus-daemon[616]: [system] Successfully activated service 'org.freedesktop.systemd1'
client1 # [   14.655863] dhcpcd[557]: eth0: leased 10.0.2.15 for 86400 seconds
client1 # [   14.674405] dhcpcd[557]: eth0: adding route to 10.0.2.0/24
client1 # [   14.684472] dhcpcd[557]: eth0: adding default route via 10.0.2.2
client1 # [   14.774220] systemd[1]: Finished Networking Setup.
client1 # [   14.790349] systemd[1]: Starting Extra networking commands....
client1 # [   14.806244] systemd[1]: Finished Extra networking commands..
client1 # [   14.810562] systemd[1]: Reached target Network.
client1 # [   15.831853] nscd[624]: 624 monitored file `/etc/resolv.conf` was written to
client1 # [   15.882470] systemd[1]: Stopping Name Service Cache Daemon...
client1 # [   15.895774] systemd[1]: nscd.service: Deactivated successfully.
client1 # [   15.902046] systemd[1]: Stopped Name Service Cache Daemon.
client1 # [   15.912120] systemd[1]: Starting Name Service Cache Daemon...
client1 # [   15.953532] nscd[752]: 752 monitoring file `/etc/passwd` (1)
client1 # [   15.960365] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   15.963281] nscd[752]: 752 monitoring file `/etc/group` (3)
client1 # [   15.964844] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   15.966544] nscd[752]: 752 monitoring file `/etc/hosts` (4)
client1 # [   15.971466] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   15.977454] nscd[752]: 752 monitoring file `/etc/resolv.conf` (5)
client1 # [   15.980612] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   15.983318] nscd[752]: 752 monitoring file `/etc/services` (6)
client1 # [   15.985540] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   15.992853] nscd[752]: 752 monitoring file `/etc/netgroup` (7)
client1 # [   15.996201] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.003601] nscd[752]: 752 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   16.007135] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.011561] nscd[752]: 752 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   16.014503] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.025312] nscd[752]: 752 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   16.027419] systemd[1]: Started Name Service Cache Daemon.
client1 # [   16.033259] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.035034] nscd[752]: 752 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   16.039069] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.040980] nscd[752]: 752 monitoring file `/etc/nsswitch.conf` (8)
client1 # [   16.047351] nscd[752]: 752 monitoring directory `/etc` (2)
client1 # [   16.107723] dhcpcd[545]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
client1 # [   16.117925] dhcpcd[545]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
client1 # [   16.129078] dhcpcd[545]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
client1 # [   16.148320] dhcpcd[557]: eth0: soliciting an IPv6 router
client1 # [   16.153172] systemd[1]: Started DHCP Client.
client1 # [   16.156522] dhcpcd[557]: eth0: Router Advertisement from fe80::2
client1 # [   16.159402] systemd[1]: Reached target Network is Online.
client1 # [   16.162992] dhcpcd[557]: eth0: adding address fec0::5054:ff:fe12:3456/64
client1 # [   16.165766] systemd[1]: Mounting /data...
client1 # [   16.167563] dhcpcd[557]: eth0: adding route to fec0::/64
client1 # [   16.174713] systemd[1]: Starting Notify NFS peers of a restart...
client1 # [   16.178041] dhcpcd[557]: eth0: adding default route via fe80::2
client1 # [   16.241378] sm-notify[767]: Version 2.5.1 starting
client1 # [   16.271353] sm-notify[767]: Backgrounding to notify hosts...
client1 # [   16.277149] systemd[1]: Started Notify NFS peers of a restart.
client1 # [   16.282606] sm-notify[769]: Running as root.  chown /var/lib/nfs to choose different user
server # [  109.934741] kernel tried to execute NX-protected page - exploit attempt? (uid: 0)
server # [  109.936234] BUG: unable to handle page fault for address: ffff96f3826140b0
server # [  109.937506] #PF: supervisor instruction fetch in kernel mode
server # [  109.939449] #PF: error_code(0x0011) - permissions violation
server # [  109.947378] PGD 28801067 P4D 28801067 PUD 28802067 PMD 243a063 PTE 8000000002614163
server # [  109.951727] Oops: 0011 [#1] SMP NOPTI
server # [  109.954880] CPU: 0 PID: 862 Comm: lockd Not tainted 5.15.12 #1-NixOS
server # [  109.960757] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org 04/01/2014
server # [  109.982281] RIP: 0010:0xffff96f3826140b0
server # [  109.983975] Code: ff ff c0 50 19 81 f3 96 ff ff 90 50 38 82 f3 96 ff ff 50 5e 61 82 f3 96 ff ff a0 40 61 82 f3 96 ff ff a0 40 61 82 f3 96 ff ff <b0> 40 61 82 f3 96 ff ff b0 40 61 82 f3 96 ff ff 50 b8 72 88 f3 96
server # [  109.991780] RSP: 0018:ffffb7d3808d7c30 EFLAGS: 00010282
server # [  109.997293] RAX: ffff96f3826140b0 RBX: ffff96f382612ae8 RCX: 0000000000000000
server # [  110.000292] RDX: ffffb7d3808d7c38 RSI: 0000000000000006 RDI: ffff96f382612ae8
server # [  110.003355] RBP: ffff96f389d0ee00 R08: ffffb7d3808d7c38 R09: 0000000000000000
server # [  110.006370] R10: 0000000000000001 R11: 0000000000000000 R12: ffff96f381389578
server # [  110.009372] R13: ffffffffc061ff60 R14: ffff96f382322438 R15: ffff96f389d0ee00
server # [  110.016252] FS:  0000000000000000(0000) GS:ffff96f3bd800000(0000) knlGS:0000000000000000
server # [  110.019771] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
server # [  110.022255] CR2: ffff96f3826140b0 CR3: 0000000008708000 CR4: 00000000000006f0
server # [  110.025204] Call Trace:
server # [  110.026257]  <TASK>
server # [  110.027152]  ? nlm_unlock_files+0x6e/0xb0 [lockd]
server # [  110.029131]  ? __cond_resched+0x16/0x40
server # [  110.030708]  ? nlmsvc_mark_host+0x30/0x30 [lockd]
server # [  110.032651]  ? mutex_lock+0xe/0x30
server # [  110.034066]  ? __raw_callee_save___native_queued_spin_unlock+0x11/0x1e
server # [  110.036779]  ? nlm_traverse_files+0x157/0x290 [lockd]
server # [  110.040857]  ? nlmsvc_free_host_resources+0x27/0x40 [lockd]
server # [  110.042326]  ? nlm_host_rebooted+0x23/0x90 [lockd]
server # [  110.043723]  ? nlmsvc_proc_sm_notify+0xae/0x110 [lockd]
server # [  110.045085]  ? nlmsvc_decode_reboot+0x83/0xb0 [lockd]
server # [  110.046491]  ? nlmsvc_dispatch+0x89/0x180 [lockd]
server # [  110.047942]  ? svc_process_common+0x3cb/0x6c0 [sunrpc]
server # [  110.049309]  ? lockd_inet6addr_event+0xf0/0xf0 [lockd]
server # [  110.050433]  ? svc_process+0xb7/0xf0 [sunrpc]
server # [  110.054643]  ? lockd+0xc5/0x1b0 [lockd]
server # [  110.055484]  ? set_grace_period+0x90/0x90 [lockd]
server # [  110.056746]  ? kthread+0x127/0x150
server # [  110.057691]  ? set_kthread_struct+0x40/0x40
server # [  110.058579]  ? ret_from_fork+0x22/0x30
server # [  110.059485]  </TASK>
server # [  110.059976] Modules linked in: af_packet cfg80211 rfkill 8021q ppdev bochs edac_core drm_vram_helper drm_ttm_helper ttm drm_kms_helper joydev evdev input_leds psmouse led_class mousedev mac_hid serio_raw fb_sys_fops syscopyarea sysfillrect sysimgblt virtio_input i2c_piix4 parport_pc floppy parport ata_generic intel_agp pata_acpi intel_gtt qemu_fw_cfg tiny_power_button button sch_fq_codel nfsd auth_rpcgss nfs_acl lockd loop grace tun tap macvlan drm sunrpc bridge stp llc agpgart fuse backlight i2c_core pstore configfs ip_tables x_tables autofs4 overlay 9p fscache ext4 crc32c_generic crc16 mbcache jbd2 hid_generic usbhid hid sr_mod 9pnet_virtio cdrom virtio_blk 9pnet virtio_net net_failover failover atkbd libps2 uhci_hcd ata_piix ehci_hcd libata usbcore scsi_mod virtio_pci virtio_pci_modern_dev usb_common scsi_common i8042 rtc_cmos serio dm_mod virtio_rng rng_core virtio_console virtio_balloon virtio virtio_ring
server # [  110.108507] CR2: ffff96f3826140b0
server # [  110.109404] ---[ end trace e81b30ba89894db9 ]---
server # [  110.111011] RIP: 0010:0xffff96f3826140b0
server # [  110.111783] Code: ff ff c0 50 19 81 f3 96 ff ff 90 50 38 82 f3 96 ff ff 50 5e 61 82 f3 96 ff ff a0 40 61 82 f3 96 ff ff a0 40 61 82 f3 96 ff ff <b0> 40 61 82 f3 96 ff ff b0 40 61 82 f3 96 ff ff 50 b8 72 88 f3 96
server # [  110.115380] RSP: 0018:ffffb7d3808d7c30 EFLAGS: 00010282
server # [  110.116397] RAX: ffff96f3826140b0 RBX: ffff96f382612ae8 RCX: 0000000000000000
server # [  110.118345] RDX: ffffb7d3808d7c38 RSI: 0000000000000006 RDI: ffff96f382612ae8
server # [  110.121416] RBP: ffff96f389d0ee00 R08: ffffb7d3808d7c38 R09: 0000000000000000
server # [  110.124379] R10: 0000000000000001 R11: 0000000000000000 R12: ffff96f381389578
server # [  110.127413] R13: ffffffffc061ff60 R14: ffff96f382322438 R15: ffff96f389d0ee00
server # [  110.138841] FS:  0000000000000000(0000) GS:ffff96f3bd800000(0000) knlGS:0000000000000000
server # [  110.142194] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
server # [  110.144589] CR2: ffff96f3826140b0 CR3: 0000000008708000 CR4: 00000000000006f0
client1 # [   16.812150] systemd[1]: Starting NFS status monitor for NFSv2/3 locking....
client1 # [   16.892135] rpc.statd[776]: Version 2.5.1 starting
client1 # [   16.893901] rpc.statd[776]: Flags: TI-RPC
client1 # [   16.902068] rpc.statd[776]: Running as root.  chown /var/lib/nfs to choose different user
client1 # [   16.944059] systemd[1]: Started NFS status monitor for NFSv2/3 locking..
client1 # [   17.001181] mount[777]: Created symlink /run/systemd/system/remote-fs.target → /nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/example/systemd/system/remote-fs.target.
client1 # [   17.004362] mount[777]: Created symlink /run/systemd/system/remote-fs.target.wants/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client1 # [   17.011761] mount[777]: Created symlink /run/systemd/system/rpc-statd.service → /nix/store/lkc9wixsh3dii50xl8phbh6i32sxm9c4-nfs-utils-2.5.1/etc/systemd/system/rpc-statd.service.
client1 # [   17.015609] systemd[1]: Reloading.
client1 # [   17.712900] systemd-fstab-generator[783]: Checking was requested for "nix-store", but it is not a device.
client1 # [   17.721978] systemd-fstab-generator[783]: Checking was requested for "shared", but it is not a device.
client1 # [   17.727277] systemd-fstab-generator[783]: Checking was requested for "xchg", but it is not a device.
client1 # [   18.679098] FS-Cache: Netfs 'nfs' registered for caching
server # [  111.877883] rpc.mountd[857]: authenticated mount request from 192.168.1.1:1002 for /data (/data)
client1 # [   18.452444] systemd[1]: Mounted /data.
client1 # [   18.453426] systemd[1]: Reached target Remote File Systems.
client1 # [   18.456408] systemd[1]: Starting Permit User Sessions...
client1 # [   18.502192] systemd[1]: Finished Permit User Sessions.
client1 # [   18.505246] systemd[1]: Started Getty on tty1.
client1 # [   18.507246] systemd[1]: Reached target Login Prompts.
client1 # [   18.509622] systemd[1]: Reached target Multi-User System.
client1 # [   18.632895] systemd[1]: Startup finished in 7.617s (kernel) + 10.891s (userspace) = 18.508s.
server # [  133.431426] rpc.statd[793]: process_notify_list: Can't callback server (100021,3), giving up
client2 # [  169.966268] lockd: server server not responding, still trying
server # [  934.559367] systemd[1]: Starting Cleanup of Temporary Directories...
server # [  934.649302] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
server # [  934.651822] systemd[1]: Finished Cleanup of Temporary Directories.
client2 # [  949.387132] systemd[1]: Starting Cleanup of Temporary Directories...
client2 # [  949.457445] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
client2 # [  949.460149] systemd[1]: Finished Cleanup of Temporary Directories.
Test "client 2 obtains lock after resetting client 1" failed with error: "action timed out after 900 seconds"
cleanup
kill machine (pid 130)
client1 # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
kill machine (pid 99)
client2 # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
kill machine (pid 10)
server # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/bin/python3.9)
(finished: cleanup, in 0.19 seconds)
kill vlan (pid 9)
kill vlan (pid 8)
kill vlan (pid 7)
builder for '/nix/store/9y5bxapr730m8yljcgnvjy9da5n9hhj7-vm-test-run-nfs.drv' failed with exit code 1
```

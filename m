From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 247.6 -> 248
Date: Sun, 18 Apr 2021 12:33:49 +0000
Message-ID: <119790.c821984836@nixpkgs.nixlore.dev>
In-Reply-To: <119790@nixpkgs.nixlore.dev>
References: <119790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119790#issuecomment-821984836
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system hangs indefinitely, with `systemd.debug-shell` boot parameter the debug shell is available even when the system hangs. (Magic SysRq is working in both cases.)
It seems to be that the `multi-user.target` is not reached, but the logs contain a `systemd[1]: Reached target Multi-User System.`. After `systemctl start multi-user.target` the system boots just fine.

Details:
1. boot with `systemd.debug-shell`
2. change to tty9
3. `systemctl status`
```
    ● test01
    State: running
     Jobs: 0 queued
   Failed: 0 units
    Since: Sun 2021-04-18 12:12:38 UTC; 24s ago
   CGroup: /
           ├─init.scope 
           │ └─1 systemd
           └─system.slice 
             ├─debug-shell.service 
             │ ├─435 /nix/store/bbp2qxxsihmx87w30qvi1c020vggkdqn-bash-interactive-4.4-p23/bin/bash
             │ └─634 systemctl status
             ├─systemd-udevd.service 
             │ └─445 /nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd-udevd
             ├─systemd-journald.service 
             │ └─439 /nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd-journald
             └─systemd-timesyncd.service 
               └─468 /nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd-timesyncd

```
4. `systemctl get-default # multi-user.target`
5. `systemctl start multi-user.target`
6. system is up and running tty1 contains login screen, ssh works

 journalctl -b
```
Apr 18 12:12:38 test01 kernel: Linux version 5.10.29 (nixbld@localhost) (gcc (GCC) 10.2.0, GNU ld (GNU Binutils) 2.35.1) #1-NixOS SMP Sat Apr 10 11:36:11 UTC 2021
Apr 18 12:12:38 test01 kernel: Command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/qb1xyqdnrvsnv77c4iqzd8lmslclcl7l-linux-5.10.29/bzImage init=/nix/store/fgi3adlp2iv9gs9hlxkdk8isn8d57a0a-nixos-system-test01-21.05pre-git/init loglevel=4 systemd.debug-shell
Apr 18 12:12:38 test01 kernel: x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
Apr 18 12:12:38 test01 kernel: x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
Apr 18 12:12:38 test01 kernel: x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
Apr 18 12:12:38 test01 kernel: x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
Apr 18 12:12:38 test01 kernel: x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.
Apr 18 12:12:38 test01 kernel: BIOS-provided physical RAM map:
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x0000000000100000-0x000000007ffdbfff] usable
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x000000007ffdc000-0x000000007fffffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x00000000b0000000-0x00000000bfffffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x00000000fed1c000-0x00000000fed1ffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved
Apr 18 12:12:38 test01 kernel: BIOS-e820: [mem 0x0000000100000000-0x000000013fffffff] usable
Apr 18 12:12:38 test01 kernel: NX (Execute Disable) protection: active
Apr 18 12:12:38 test01 kernel: SMBIOS 2.8 present.
Apr 18 12:12:38 test01 kernel: DMI: QEMU Standard PC (Q35 + ICH9, 2009), BIOS rel-1.13.0-48-gd9c812dda519-prebuilt.qemu.org 04/01/2014
Apr 18 12:12:38 test01 kernel: Hypervisor detected: KVM
Apr 18 12:12:38 test01 kernel: kvm-clock: Using msrs 4b564d01 and 4b564d00
Apr 18 12:12:38 test01 kernel: kvm-clock: cpu 0, msr 7b719001, primary cpu clock
Apr 18 12:12:38 test01 kernel: kvm-clock: using sched offset of 14933966265797 cycles
Apr 18 12:12:38 test01 kernel: clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns
Apr 18 12:12:38 test01 kernel: tsc: Detected 1991.999 MHz processor
Apr 18 12:12:38 test01 kernel: e820: update [mem 0x00000000-0x00000fff] usable ==> reserved
Apr 18 12:12:38 test01 kernel: e820: remove [mem 0x000a0000-0x000fffff] usable
Apr 18 12:12:38 test01 kernel: last_pfn = 0x140000 max_arch_pfn = 0x400000000
Apr 18 12:12:38 test01 kernel: MTRR default type: write-back
Apr 18 12:12:38 test01 kernel: MTRR fixed ranges enabled:
Apr 18 12:12:38 test01 kernel:   00000-9FFFF write-back
Apr 18 12:12:38 test01 kernel:   A0000-BFFFF uncachable
Apr 18 12:12:38 test01 kernel:   C0000-FFFFF write-protect
Apr 18 12:12:38 test01 kernel: MTRR variable ranges enabled:
Apr 18 12:12:38 test01 kernel:   0 base 00C0000000 mask FFC0000000 uncachable
Apr 18 12:12:38 test01 kernel:   1 disabled
Apr 18 12:12:38 test01 kernel:   2 disabled
Apr 18 12:12:38 test01 kernel:   3 disabled
Apr 18 12:12:38 test01 kernel:   4 disabled
Apr 18 12:12:38 test01 kernel:   5 disabled
Apr 18 12:12:38 test01 kernel:   6 disabled
Apr 18 12:12:38 test01 kernel:   7 disabled
Apr 18 12:12:38 test01 kernel: x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT  
Apr 18 12:12:38 test01 kernel: last_pfn = 0x7ffdc max_arch_pfn = 0x400000000
Apr 18 12:12:38 test01 kernel: found SMP MP-table at [mem 0x000f5aa0-0x000f5aaf]
Apr 18 12:12:38 test01 kernel: ACPI: Early table checksum verification disabled
Apr 18 12:12:38 test01 kernel: ACPI: RSDP 0x00000000000F58B0 000014 (v00 BOCHS )
Apr 18 12:12:38 test01 kernel: ACPI: RSDT 0x000000007FFE1FE3 000034 (v01 BOCHS  BXPCRSDT 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: FACP 0x000000007FFE1E13 0000F4 (v03 BOCHS  BXPCFACP 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: DSDT 0x000000007FFE0040 001DD3 (v01 BOCHS  BXPCDSDT 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: FACS 0x000000007FFE0000 000040
Apr 18 12:12:38 test01 kernel: ACPI: APIC 0x000000007FFE1F07 000078 (v01 BOCHS  BXPCAPIC 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: MCFG 0x000000007FFE1F7F 00003C (v01 BOCHS  BXPCMCFG 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: WAET 0x000000007FFE1FBB 000028 (v01 BOCHS  BXPCWAET 00000001 BXPC 00000001)
Apr 18 12:12:38 test01 kernel: ACPI: Reserving FACP table memory at [mem 0x7ffe1e13-0x7ffe1f06]
Apr 18 12:12:38 test01 kernel: ACPI: Reserving DSDT table memory at [mem 0x7ffe0040-0x7ffe1e12]
Apr 18 12:12:38 test01 kernel: ACPI: Reserving FACS table memory at [mem 0x7ffe0000-0x7ffe003f]
Apr 18 12:12:38 test01 kernel: ACPI: Reserving APIC table memory at [mem 0x7ffe1f07-0x7ffe1f7e]
Apr 18 12:12:38 test01 kernel: ACPI: Reserving MCFG table memory at [mem 0x7ffe1f7f-0x7ffe1fba]
Apr 18 12:12:38 test01 kernel: ACPI: Reserving WAET table memory at [mem 0x7ffe1fbb-0x7ffe1fe2]
Apr 18 12:12:38 test01 kernel: check: Scanning 1 areas for low memory corruption
Apr 18 12:12:38 test01 kernel: Using GB pages for direct mapping
Apr 18 12:12:38 test01 kernel: RAMDISK: [mem 0x36ce5000-0x37669fff]
Apr 18 12:12:38 test01 kernel: ACPI: Local APIC address 0xfee00000
Apr 18 12:12:38 test01 kernel: No NUMA configuration found
Apr 18 12:12:38 test01 kernel: Faking a node at [mem 0x0000000000000000-0x000000013fffffff]
Apr 18 12:12:38 test01 kernel: NODE_DATA(0) allocated [mem 0x13fff9000-0x13fffdfff]
Apr 18 12:12:38 test01 kernel: Zone ranges:
Apr 18 12:12:38 test01 kernel:   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
Apr 18 12:12:38 test01 kernel:   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
Apr 18 12:12:38 test01 kernel:   Normal   [mem 0x0000000100000000-0x000000013fffffff]
Apr 18 12:12:38 test01 kernel:   Device   empty
Apr 18 12:12:38 test01 kernel: Movable zone start for each node
Apr 18 12:12:38 test01 kernel: Early memory node ranges
Apr 18 12:12:38 test01 kernel:   node   0: [mem 0x0000000000001000-0x000000000009efff]
Apr 18 12:12:38 test01 kernel:   node   0: [mem 0x0000000000100000-0x000000007ffdbfff]
Apr 18 12:12:38 test01 kernel:   node   0: [mem 0x0000000100000000-0x000000013fffffff]
Apr 18 12:12:38 test01 kernel: Initmem setup node 0 [mem 0x0000000000001000-0x000000013fffffff]
Apr 18 12:12:38 test01 kernel: On node 0 totalpages: 786298
Apr 18 12:12:38 test01 kernel:   DMA zone: 64 pages used for memmap
Apr 18 12:12:38 test01 kernel:   DMA zone: 21 pages reserved
Apr 18 12:12:38 test01 kernel:   DMA zone: 3998 pages, LIFO batch:0
Apr 18 12:12:38 test01 kernel:   DMA zone: 28770 pages in unavailable ranges
Apr 18 12:12:38 test01 kernel:   DMA32 zone: 8128 pages used for memmap
Apr 18 12:12:38 test01 kernel:   DMA32 zone: 520156 pages, LIFO batch:63
Apr 18 12:12:38 test01 kernel:   DMA32 zone: 36 pages in unavailable ranges
Apr 18 12:12:38 test01 kernel:   Normal zone: 4096 pages used for memmap
Apr 18 12:12:38 test01 kernel:   Normal zone: 262144 pages, LIFO batch:63
Apr 18 12:12:38 test01 kernel: ACPI: PM-Timer IO Port: 0x608
Apr 18 12:12:38 test01 kernel: ACPI: Local APIC address 0xfee00000
Apr 18 12:12:38 test01 kernel: ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])
Apr 18 12:12:38 test01 kernel: IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23
Apr 18 12:12:38 test01 kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
Apr 18 12:12:38 test01 kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)
Apr 18 12:12:38 test01 kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)
Apr 18 12:12:38 test01 kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)
Apr 18 12:12:38 test01 kernel: ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)
Apr 18 12:12:38 test01 kernel: ACPI: IRQ0 used by override.
Apr 18 12:12:38 test01 kernel: ACPI: IRQ5 used by override.
Apr 18 12:12:38 test01 kernel: ACPI: IRQ9 used by override.
Apr 18 12:12:38 test01 kernel: ACPI: IRQ10 used by override.
Apr 18 12:12:38 test01 kernel: ACPI: IRQ11 used by override.
Apr 18 12:12:38 test01 kernel: Using ACPI (MADT) for SMP configuration information
Apr 18 12:12:38 test01 kernel: TSC deadline timer available
Apr 18 12:12:38 test01 kernel: smpboot: Allowing 1 CPUs, 0 hotplug CPUs
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x7ffdc000-0x7fffffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0x80000000-0xafffffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xb0000000-0xbfffffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xc0000000-0xfed1bfff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xfed1c000-0xfed1ffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xfed20000-0xfeffbfff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xfeffc000-0xfeffffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xff000000-0xfffbffff]
Apr 18 12:12:38 test01 kernel: PM: hibernation: Registered nosave memory: [mem 0xfffc0000-0xffffffff]
Apr 18 12:12:38 test01 kernel: [mem 0xc0000000-0xfed1bfff] available for PCI devices
Apr 18 12:12:38 test01 kernel: Booting paravirtualized kernel on KVM
Apr 18 12:12:38 test01 kernel: clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns
Apr 18 12:12:38 test01 kernel: setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1
Apr 18 12:12:38 test01 kernel: percpu: Embedded 54 pages/cpu s183384 r8192 d29608 u2097152
Apr 18 12:12:38 test01 kernel: pcpu-alloc: s183384 r8192 d29608 u2097152 alloc=1*2097152
Apr 18 12:12:38 test01 kernel: pcpu-alloc: [0] 0 
Apr 18 12:12:38 test01 kernel: kvm-guest: stealtime: cpu 0, msr 13cc18540
Apr 18 12:12:38 test01 kernel: kvm-guest: PV spinlocks disabled, no host support
Apr 18 12:12:38 test01 kernel: Built 1 zonelists, mobility grouping on.  Total pages: 773989
Apr 18 12:12:38 test01 kernel: Policy zone: Normal
Apr 18 12:12:38 test01 kernel: Kernel command line: BOOT_IMAGE=(hd0,msdos1)/nix/store/qb1xyqdnrvsnv77c4iqzd8lmslclcl7l-linux-5.10.29/bzImage init=/nix/store/fgi3adlp2iv9gs9hlxkdk8isn8d57a0a-nixos-system-test01-21.05pre-git/init loglevel=4 systemd.debug-shell
Apr 18 12:12:38 test01 kernel: Dentry cache hash table entries: 524288 (order: 10, 4194304 bytes, linear)
Apr 18 12:12:38 test01 kernel: Inode-cache hash table entries: 262144 (order: 9, 2097152 bytes, linear)
Apr 18 12:12:38 test01 kernel: mem auto-init: stack:off, heap alloc:off, heap free:off
Apr 18 12:12:38 test01 kernel: Memory: 2986912K/3145192K available (12295K kernel code, 2192K rwdata, 2400K rodata, 1540K init, 1056K bss, 158020K reserved, 0K cma-reserved)
Apr 18 12:12:38 test01 kernel: SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1
Apr 18 12:12:38 test01 kernel: Kernel/User page tables isolation: enabled
Apr 18 12:12:38 test01 kernel: ftrace: allocating 33669 entries in 132 pages
Apr 18 12:12:38 test01 kernel: ftrace: allocated 132 pages with 2 groups
Apr 18 12:12:38 test01 kernel: rcu: Hierarchical RCU implementation.
Apr 18 12:12:38 test01 kernel: rcu:         RCU event tracing is enabled.
Apr 18 12:12:38 test01 kernel: rcu:         RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.
Apr 18 12:12:38 test01 kernel:         Trampoline variant of Tasks RCU enabled.
Apr 18 12:12:38 test01 kernel:         Rude variant of Tasks RCU enabled.
Apr 18 12:12:38 test01 kernel:         Tracing variant of Tasks RCU enabled.
Apr 18 12:12:38 test01 kernel: rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.
Apr 18 12:12:38 test01 kernel: rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1
Apr 18 12:12:38 test01 kernel: NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16
Apr 18 12:12:38 test01 kernel: random: crng done (trusting CPU's manufacturer)
Apr 18 12:12:38 test01 kernel: Console: colour VGA+ 80x25
Apr 18 12:12:38 test01 kernel: printk: console [tty0] enabled
Apr 18 12:12:38 test01 kernel: ACPI: Core revision 20200925
Apr 18 12:12:38 test01 kernel: APIC: Switch to symmetric I/O mode setup
Apr 18 12:12:38 test01 kernel: x2apic enabled
Apr 18 12:12:38 test01 kernel: Switched APIC routing to physical x2apic.
Apr 18 12:12:38 test01 kernel: clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x396d4ffc055, max_idle_ns: 881590662783 ns
Apr 18 12:12:38 test01 kernel: Calibrating delay loop (skipped) preset value.. 3983.99 BogoMIPS (lpj=1991999)
Apr 18 12:12:38 test01 kernel: pid_max: default: 32768 minimum: 301
Apr 18 12:12:38 test01 kernel: LSM: Security Framework initializing
Apr 18 12:12:38 test01 kernel: Yama: becoming mindful.
Apr 18 12:12:38 test01 kernel: SELinux:  Initializing.
Apr 18 12:12:38 test01 kernel: Mount-cache hash table entries: 8192 (order: 4, 65536 bytes, linear)
Apr 18 12:12:38 test01 kernel: Mountpoint-cache hash table entries: 8192 (order: 4, 65536 bytes, linear)
Apr 18 12:12:38 test01 kernel: x86/cpu: User Mode Instruction Prevention (UMIP) activated
Apr 18 12:12:38 test01 kernel: Last level iTLB entries: 4KB 0, 2MB 0, 4MB 0
Apr 18 12:12:38 test01 kernel: Last level dTLB entries: 4KB 0, 2MB 0, 4MB 0, 1GB 0
Apr 18 12:12:38 test01 kernel: Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization
Apr 18 12:12:38 test01 kernel: Spectre V2 : Mitigation: Full generic retpoline
Apr 18 12:12:38 test01 kernel: Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch
Apr 18 12:12:38 test01 kernel: Spectre V2 : Enabling Restricted Speculation for firmware calls
Apr 18 12:12:38 test01 kernel: Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier
Apr 18 12:12:38 test01 kernel: Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl and seccomp
Apr 18 12:12:38 test01 kernel: SRBDS: Unknown: Dependent on hypervisor status
Apr 18 12:12:38 test01 kernel: MDS: Mitigation: Clear CPU buffers
Apr 18 12:12:38 test01 kernel: Freeing SMP alternatives memory: 32K
Apr 18 12:12:38 test01 kernel: smpboot: CPU0: Intel Core Processor (Skylake, IBRS) (family: 0x6, model: 0x5e, stepping: 0x3)
Apr 18 12:12:38 test01 kernel: Performance Events: unsupported p6 CPU model 94 no PMU driver, software events only.
Apr 18 12:12:38 test01 kernel: rcu: Hierarchical SRCU implementation.
Apr 18 12:12:38 test01 kernel: smp: Bringing up secondary CPUs ...
Apr 18 12:12:38 test01 kernel: smp: Brought up 1 node, 1 CPU
Apr 18 12:12:38 test01 kernel: smpboot: Max logical packages: 1
Apr 18 12:12:38 test01 kernel: smpboot: Total of 1 processors activated (3983.99 BogoMIPS)
Apr 18 12:12:38 test01 kernel: devtmpfs: initialized
Apr 18 12:12:38 test01 kernel: x86/mm: Memory block size: 128MB
Apr 18 12:12:38 test01 kernel: clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
Apr 18 12:12:38 test01 kernel: futex hash table entries: 256 (order: 2, 16384 bytes, linear)
Apr 18 12:12:38 test01 kernel: pinctrl core: initialized pinctrl subsystem
Apr 18 12:12:38 test01 kernel: NET: Registered protocol family 16
Apr 18 12:12:38 test01 kernel: audit: initializing netlink subsys (disabled)
Apr 18 12:12:38 test01 kernel: thermal_sys: Registered thermal governor 'bang_bang'
Apr 18 12:12:38 test01 kernel: thermal_sys: Registered thermal governor 'step_wise'
Apr 18 12:12:38 test01 kernel: thermal_sys: Registered thermal governor 'user_space'
Apr 18 12:12:38 test01 kernel: cpuidle: using governor menu
Apr 18 12:12:38 test01 kernel: ACPI: bus type PCI registered
Apr 18 12:12:38 test01 kernel: acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
Apr 18 12:12:38 test01 kernel: PCI: MMCONFIG for domain 0000 [bus 00-ff] at [mem 0xb0000000-0xbfffffff] (base 0xb0000000)
Apr 18 12:12:38 test01 kernel: PCI: MMCONFIG at [mem 0xb0000000-0xbfffffff] reserved in E820
Apr 18 12:12:38 test01 kernel: PCI: Using configuration type 1 for base access
Apr 18 12:12:38 test01 kernel: Kprobes globally optimized
Apr 18 12:12:38 test01 kernel: audit: type=2000 audit(1618747956.689:1): state=initialized audit_enabled=0 res=1
Apr 18 12:12:38 test01 kernel: HugeTLB registered 1.00 GiB page size, pre-allocated 0 pages
Apr 18 12:12:38 test01 kernel: HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Module Device)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Processor Device)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(3.0 _SCP Extensions)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Processor Aggregator Device)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Linux-Dell-Video)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)
Apr 18 12:12:38 test01 kernel: ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)
Apr 18 12:12:38 test01 kernel: ACPI: 1 ACPI AML tables successfully acquired and loaded
Apr 18 12:12:38 test01 kernel: ACPI: Interpreter enabled
Apr 18 12:12:38 test01 kernel: ACPI: (supports S0 S5)
Apr 18 12:12:38 test01 kernel: ACPI: Using IOAPIC for interrupt routing
Apr 18 12:12:38 test01 kernel: PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug
Apr 18 12:12:38 test01 kernel: ACPI: Enabled 1 GPEs in block 00 to 3F
Apr 18 12:12:38 test01 kernel: ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
Apr 18 12:12:38 test01 kernel: acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3]
Apr 18 12:12:38 test01 kernel: acpi PNP0A08:00: _OSC: platform does not support [LTR]
Apr 18 12:12:38 test01 kernel: acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug PME PCIeCapability]
Apr 18 12:12:38 test01 kernel: PCI host bridge to bus 0000:00
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [mem 0x80000000-0xafffffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [mem 0xc0000000-0xfebfffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [mem 0x140000000-0x93fffffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: root bus resource [bus 00-ff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:00.0: [8086:29c0] type 00 class 0x060000
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: [1b36:0100] type 00 class 0x030000
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: reg 0x10: [mem 0xf4000000-0xf7ffffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: reg 0x14: [mem 0xf8000000-0xfbffffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: reg 0x18: [mem 0xfce14000-0xfce15fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: reg 0x1c: [io  0xc040-0xc05f]
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: reg 0x30: [mem 0xfce00000-0xfce0ffff pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: reg 0x10: [mem 0xfce16000-0xfce16fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: reg 0x10: [mem 0xfce17000-0xfce17fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: reg 0x10: [mem 0xfce18000-0xfce18fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: reg 0x10: [mem 0xfce19000-0xfce19fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: reg 0x10: [mem 0xfce1a000-0xfce1afff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: reg 0x10: [mem 0xfce1b000-0xfce1bfff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: [1b36:000c] type 01 class 0x060400
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: reg 0x10: [mem 0xfce1c000-0xfce1cfff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:1b.0: [8086:293e] type 00 class 0x040300
Apr 18 12:12:38 test01 kernel: pci 0000:00:1b.0: reg 0x10: [mem 0xfce10000-0xfce13fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.0: [8086:2918] type 00 class 0x060100
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.0: quirk: [io  0x0600-0x067f] claimed by ICH6 ACPI/GPIO/TCO
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.2: [8086:2922] type 00 class 0x010601
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.2: reg 0x20: [io  0xc060-0xc07f]
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.2: reg 0x24: [mem 0xfce1d000-0xfce1dfff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.3: [8086:2930] type 00 class 0x0c0500
Apr 18 12:12:38 test01 kernel: pci 0000:00:1f.3: reg 0x20: [io  0x0700-0x073f]
Apr 18 12:12:38 test01 kernel: pci 0000:01:00.0: [1af4:1041] type 00 class 0x020000
Apr 18 12:12:38 test01 kernel: pci 0000:01:00.0: reg 0x14: [mem 0xfcc40000-0xfcc40fff]
Apr 18 12:12:38 test01 kernel: pci 0000:01:00.0: reg 0x20: [mem 0xfea00000-0xfea03fff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:01:00.0: reg 0x30: [mem 0xfcc00000-0xfcc3ffff pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: PCI bridge to [bus 01]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0:   bridge window [mem 0xfcc00000-0xfcdfffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:02:00.0: [1b36:000d] type 00 class 0x0c0330
Apr 18 12:12:38 test01 kernel: pci 0000:02:00.0: reg 0x10: [mem 0xfca00000-0xfca03fff 64bit]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: PCI bridge to [bus 02]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1:   bridge window [mem 0xfca00000-0xfcbfffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1:   bridge window [mem 0xfe800000-0xfe9fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:03:00.0: [1af4:1043] type 00 class 0x078000
Apr 18 12:12:38 test01 kernel: pci 0000:03:00.0: reg 0x14: [mem 0xfc800000-0xfc800fff]
Apr 18 12:12:38 test01 kernel: pci 0000:03:00.0: reg 0x20: [mem 0xfe600000-0xfe603fff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: PCI bridge to [bus 03]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2:   bridge window [mem 0xfc800000-0xfc9fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2:   bridge window [mem 0xfe600000-0xfe7fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:04:00.0: [1af4:1042] type 00 class 0x010000
Apr 18 12:12:38 test01 kernel: pci 0000:04:00.0: reg 0x14: [mem 0xfc600000-0xfc600fff]
Apr 18 12:12:38 test01 kernel: pci 0000:04:00.0: reg 0x20: [mem 0xfe400000-0xfe403fff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: PCI bridge to [bus 04]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3:   bridge window [mem 0xfc600000-0xfc7fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3:   bridge window [mem 0xfe400000-0xfe5fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:05:00.0: [1af4:1045] type 00 class 0x00ff00
Apr 18 12:12:38 test01 kernel: pci 0000:05:00.0: reg 0x20: [mem 0xfe200000-0xfe203fff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: PCI bridge to [bus 05]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4:   bridge window [mem 0xfc400000-0xfc5fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4:   bridge window [mem 0xfe200000-0xfe3fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:06:00.0: [1af4:1044] type 00 class 0x00ff00
Apr 18 12:12:38 test01 kernel: pci 0000:06:00.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: PCI bridge to [bus 06]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5:   bridge window [mem 0xfc200000-0xfc3fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5:   bridge window [mem 0xfe000000-0xfe1fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: PCI bridge to [bus 07]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6:   bridge window [mem 0xfc000000-0xfc1fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6:   bridge window [mem 0xfde00000-0xfdffffff 64bit pref]
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKA] (IRQs 5 *10 11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKB] (IRQs 5 *10 11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKC] (IRQs 5 10 *11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKD] (IRQs 5 10 *11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKE] (IRQs 5 *10 11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKF] (IRQs 5 *10 11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKG] (IRQs 5 10 *11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [LNKH] (IRQs 5 10 *11)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIA] (IRQs *16)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIB] (IRQs *17)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIC] (IRQs *18)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSID] (IRQs *19)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIE] (IRQs *20)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIF] (IRQs *21)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIG] (IRQs *22)
Apr 18 12:12:38 test01 kernel: ACPI: PCI Interrupt Link [GSIH] (IRQs *23)
Apr 18 12:12:38 test01 kernel: iommu: Default domain type: Translated 
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: vgaarb: setting as boot VGA device
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: vgaarb: bridge control possible
Apr 18 12:12:38 test01 kernel: vgaarb: loaded
Apr 18 12:12:38 test01 kernel: NetLabel: Initializing
Apr 18 12:12:38 test01 kernel: NetLabel:  domain hash size = 128
Apr 18 12:12:38 test01 kernel: NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO
Apr 18 12:12:38 test01 kernel: NetLabel:  unlabeled traffic allowed by default
Apr 18 12:12:38 test01 kernel: PCI: Using ACPI for IRQ routing
Apr 18 12:12:38 test01 kernel: PCI: pci_cache_line_size set to 64 bytes
Apr 18 12:12:38 test01 kernel: e820: reserve RAM buffer [mem 0x0009fc00-0x0009ffff]
Apr 18 12:12:38 test01 kernel: e820: reserve RAM buffer [mem 0x7ffdc000-0x7fffffff]
Apr 18 12:12:38 test01 kernel: clocksource: Switched to clocksource kvm-clock
Apr 18 12:12:38 test01 kernel: VFS: Disk quotas dquot_6.6.0
Apr 18 12:12:38 test01 kernel: VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)
Apr 18 12:12:38 test01 kernel: pnp: PnP ACPI init
Apr 18 12:12:38 test01 kernel: pnp 00:00: Plug and Play ACPI device, IDs PNP0501 (active)
Apr 18 12:12:38 test01 kernel: pnp 00:01: Plug and Play ACPI device, IDs PNP0303 (active)
Apr 18 12:12:38 test01 kernel: pnp 00:02: Plug and Play ACPI device, IDs PNP0f13 (active)
Apr 18 12:12:38 test01 kernel: pnp 00:03: Plug and Play ACPI device, IDs PNP0b00 (active)
Apr 18 12:12:38 test01 kernel: pnp: PnP ACPI: found 4 devices
Apr 18 12:12:38 test01 kernel: clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns
Apr 18 12:12:38 test01 kernel: NET: Registered protocol family 2
Apr 18 12:12:38 test01 kernel: tcp_listen_portaddr_hash hash table entries: 2048 (order: 3, 32768 bytes, linear)
Apr 18 12:12:38 test01 kernel: TCP established hash table entries: 32768 (order: 6, 262144 bytes, linear)
Apr 18 12:12:38 test01 kernel: TCP bind hash table entries: 32768 (order: 7, 524288 bytes, linear)
Apr 18 12:12:38 test01 kernel: TCP: Hash tables configured (established 32768 bind 32768)
Apr 18 12:12:38 test01 kernel: MPTCP token hash table entries: 4096 (order: 4, 98304 bytes, linear)
Apr 18 12:12:38 test01 kernel: UDP hash table entries: 2048 (order: 4, 65536 bytes, linear)
Apr 18 12:12:38 test01 kernel: UDP-Lite hash table entries: 2048 (order: 4, 65536 bytes, linear)
Apr 18 12:12:38 test01 kernel: NET: Registered protocol family 1
Apr 18 12:12:38 test01 kernel: NET: Registered protocol family 44
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: bridge window [io  0x1000-0x0fff] to [bus 01] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: bridge window [io  0x1000-0x0fff] to [bus 02] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: bridge window [io  0x1000-0x0fff] to [bus 03] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: bridge window [io  0x1000-0x0fff] to [bus 04] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: bridge window [io  0x1000-0x0fff] to [bus 05] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: bridge window [io  0x1000-0x0fff] to [bus 06] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: bridge window [io  0x1000-0x0fff] to [bus 07] add_size 1000
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: BAR 13: assigned [io  0x1000-0x1fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: BAR 13: assigned [io  0x2000-0x2fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: BAR 13: assigned [io  0x3000-0x3fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: BAR 13: assigned [io  0x4000-0x4fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: BAR 13: assigned [io  0x5000-0x5fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: BAR 13: assigned [io  0x6000-0x6fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: BAR 13: assigned [io  0x7000-0x7fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0: PCI bridge to [bus 01]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0:   bridge window [io  0x1000-0x1fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0:   bridge window [mem 0xfcc00000-0xfcdfffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1: PCI bridge to [bus 02]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1:   bridge window [io  0x2000-0x2fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1:   bridge window [mem 0xfca00000-0xfcbfffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.1:   bridge window [mem 0xfe800000-0xfe9fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2: PCI bridge to [bus 03]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2:   bridge window [io  0x3000-0x3fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2:   bridge window [mem 0xfc800000-0xfc9fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.2:   bridge window [mem 0xfe600000-0xfe7fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3: PCI bridge to [bus 04]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3:   bridge window [io  0x4000-0x4fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3:   bridge window [mem 0xfc600000-0xfc7fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.3:   bridge window [mem 0xfe400000-0xfe5fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4: PCI bridge to [bus 05]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4:   bridge window [io  0x5000-0x5fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4:   bridge window [mem 0xfc400000-0xfc5fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.4:   bridge window [mem 0xfe200000-0xfe3fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5: PCI bridge to [bus 06]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5:   bridge window [io  0x6000-0x6fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5:   bridge window [mem 0xfc200000-0xfc3fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.5:   bridge window [mem 0xfe000000-0xfe1fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6: PCI bridge to [bus 07]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6:   bridge window [io  0x7000-0x7fff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6:   bridge window [mem 0xfc000000-0xfc1fffff]
Apr 18 12:12:38 test01 kernel: pci 0000:00:02.6:   bridge window [mem 0xfde00000-0xfdffffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 7 [mem 0x80000000-0xafffffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 8 [mem 0xc0000000-0xfebfffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:00: resource 9 [mem 0x140000000-0x93fffffff window]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:01: resource 0 [io  0x1000-0x1fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:01: resource 1 [mem 0xfcc00000-0xfcdfffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:01: resource 2 [mem 0xfea00000-0xfebfffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:02: resource 0 [io  0x2000-0x2fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:02: resource 1 [mem 0xfca00000-0xfcbfffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:02: resource 2 [mem 0xfe800000-0xfe9fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:03: resource 0 [io  0x3000-0x3fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:03: resource 1 [mem 0xfc800000-0xfc9fffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:03: resource 2 [mem 0xfe600000-0xfe7fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:04: resource 0 [io  0x4000-0x4fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:04: resource 1 [mem 0xfc600000-0xfc7fffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:04: resource 2 [mem 0xfe400000-0xfe5fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:05: resource 0 [io  0x5000-0x5fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:05: resource 1 [mem 0xfc400000-0xfc5fffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:05: resource 2 [mem 0xfe200000-0xfe3fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:06: resource 0 [io  0x6000-0x6fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:06: resource 1 [mem 0xfc200000-0xfc3fffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:06: resource 2 [mem 0xfe000000-0xfe1fffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:07: resource 0 [io  0x7000-0x7fff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:07: resource 1 [mem 0xfc000000-0xfc1fffff]
Apr 18 12:12:38 test01 kernel: pci_bus 0000:07: resource 2 [mem 0xfde00000-0xfdffffff 64bit pref]
Apr 18 12:12:38 test01 kernel: pci 0000:00:01.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff]
Apr 18 12:12:38 test01 kernel: PCI Interrupt Link [GSIG] enabled at IRQ 22
Apr 18 12:12:38 test01 kernel: PCI: CLS 0 bytes, default 64
Apr 18 12:12:38 test01 kernel: Trying to unpack rootfs image as initramfs...
Apr 18 12:12:38 test01 kernel: Freeing initrd memory: 9748K
Apr 18 12:12:38 test01 kernel: PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
Apr 18 12:12:38 test01 kernel: software IO TLB: mapped [mem 0x000000007bfdc000-0x000000007ffdc000] (64MB)
Apr 18 12:12:38 test01 kernel: clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x396d4ffc055, max_idle_ns: 881590662783 ns
Apr 18 12:12:38 test01 kernel: check: Scanning for low memory corruption every 60 seconds
Apr 18 12:12:38 test01 kernel: Initialise system trusted keyrings
Apr 18 12:12:38 test01 kernel: workingset: timestamp_bits=40 max_order=20 bucket_order=0
Apr 18 12:12:38 test01 kernel: zbud: loaded
Apr 18 12:12:38 test01 kernel: Key type asymmetric registered
Apr 18 12:12:38 test01 kernel: Asymmetric key parser 'x509' registered
Apr 18 12:12:38 test01 kernel: Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)
Apr 18 12:12:38 test01 kernel: io scheduler mq-deadline registered
Apr 18 12:12:38 test01 kernel: io scheduler kyber registered
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.0: PME: Signaling with IRQ 24
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.0: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.1: PME: Signaling with IRQ 25
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.1: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.2: PME: Signaling with IRQ 26
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.2: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.3: PME: Signaling with IRQ 27
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.3: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.4: PME: Signaling with IRQ 28
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.4: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.5: PME: Signaling with IRQ 29
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.5: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.6: PME: Signaling with IRQ 30
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.6: pciehp: Slot #0 AttnBtn+ PwrCtrl+ MRL- AttnInd+ PwrInd+ HotPlug+ Surprise+ Interlock+ NoCompl- IbPresDis- LLActRep+
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.6: pciehp: Slot(0-6): Link Up
Apr 18 12:12:38 test01 kernel: intel_idle: Please enable MWAIT in BIOS SETUP
Apr 18 12:12:38 test01 kernel: Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
Apr 18 12:12:38 test01 kernel: 00:00: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A
Apr 18 12:12:38 test01 kernel: brd: module loaded
Apr 18 12:12:38 test01 kernel: intel_pstate: CPU model not supported
Apr 18 12:12:38 test01 kernel: drop_monitor: Initializing network drop monitor service
Apr 18 12:12:38 test01 kernel: NET: Registered protocol family 10
Apr 18 12:12:38 test01 kernel: Segment Routing with IPv6
Apr 18 12:12:38 test01 kernel: IPI shorthand broadcast: enabled
Apr 18 12:12:38 test01 kernel: sched_clock: Marking stable (309285993, 11690238)->(359044089, -38067858)
Apr 18 12:12:38 test01 kernel: registered taskstats version 1
Apr 18 12:12:38 test01 kernel: Loading compiled-in X.509 certificates
Apr 18 12:12:38 test01 kernel: zswap: loaded using pool lzo/zbud
Apr 18 12:12:38 test01 kernel: Key type ._fscrypt registered
Apr 18 12:12:38 test01 kernel: Key type .fscrypt registered
Apr 18 12:12:38 test01 kernel: Key type fscrypt-provisioning registered
Apr 18 12:12:38 test01 kernel: Freeing unused kernel image (initmem) memory: 1540K
Apr 18 12:12:38 test01 kernel: Write protecting the kernel read-only data: 18432k
Apr 18 12:12:38 test01 kernel: Freeing unused kernel image (text/rodata gap) memory: 2040K
Apr 18 12:12:38 test01 kernel: Freeing unused kernel image (rodata/data gap) memory: 1696K
Apr 18 12:12:38 test01 kernel: Run /init as init process
Apr 18 12:12:38 test01 kernel:   with arguments:
Apr 18 12:12:38 test01 kernel:     /init
Apr 18 12:12:38 test01 kernel:   with environment:
Apr 18 12:12:38 test01 kernel:     HOME=/
Apr 18 12:12:38 test01 kernel:     TERM=linux
Apr 18 12:12:38 test01 kernel:     BOOT_IMAGE=(hd0,msdos1)/nix/store/qb1xyqdnrvsnv77c4iqzd8lmslclcl7l-linux-5.10.29/bzImage
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:36 UTC 2021] loading module virtio_balloon...
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:36 UTC 2021] loading module virtio_console...
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:36 UTC 2021] loading module virtio_rng...
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:36 UTC 2021] loading module dm_mod...
Apr 18 12:12:38 test01 kernel: device-mapper: ioctl: 4.43.0-ioctl (2020-10-01) initialised: dm-devel@redhat.com
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:36 UTC 2021] running udev...
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] Starting version 248
Apr 18 12:12:38 test01 kernel: rtc_cmos 00:03: RTC can wake from S4
Apr 18 12:12:38 test01 kernel: rtc_cmos 00:03: registered as rtc0
Apr 18 12:12:38 test01 kernel: rtc_cmos 00:03: alarms up to one day, y3k, 242 bytes nvram
Apr 18 12:12:38 test01 kernel: i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12
Apr 18 12:12:38 test01 kernel: serio: i8042 KBD port at 0x60,0x64 irq 1
Apr 18 12:12:38 test01 kernel: serio: i8042 AUX port at 0x60,0x64 irq 12
Apr 18 12:12:38 test01 kernel: SCSI subsystem initialized
Apr 18 12:12:38 test01 kernel: input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0
Apr 18 12:12:38 test01 kernel: ACPI: bus type USB registered
Apr 18 12:12:38 test01 kernel: usbcore: registered new interface driver usbfs
Apr 18 12:12:38 test01 kernel: usbcore: registered new interface driver hub
Apr 18 12:12:38 test01 kernel: usbcore: registered new device driver usb
Apr 18 12:12:38 test01 kernel: virtio_blk virtio2: [vda] 83886080 512-byte logical blocks (42.9 GB/40.0 GiB)
Apr 18 12:12:38 test01 kernel: vda: detected capacity change from 0 to 42949672960
Apr 18 12:12:38 test01 kernel:  vda: vda1
Apr 18 12:12:38 test01 kernel: virtio_net virtio0 enp1s0: renamed from eth0
Apr 18 12:12:38 test01 kernel: libata version 3.00 loaded.
Apr 18 12:12:38 test01 kernel: ahci 0000:00:1f.2: version 3.0
Apr 18 12:12:38 test01 kernel: PCI Interrupt Link [GSIA] enabled at IRQ 16
Apr 18 12:12:38 test01 kernel: ahci 0000:00:1f.2: AHCI 0001.0000 32 slots 6 ports 1.5 Gbps 0x3f impl SATA mode
Apr 18 12:12:38 test01 kernel: ahci 0000:00:1f.2: flags: 64bit ncq only 
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: xHCI Host Controller
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: new USB bus registered, assigned bus number 1
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: hcc params 0x00087001 hci version 0x100 quirks 0x0000000000000010
Apr 18 12:12:38 test01 kernel: usb usb1: New USB device found, idVendor=1d6b, idProduct=0002, bcdDevice= 5.10
Apr 18 12:12:38 test01 kernel: usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1
Apr 18 12:12:38 test01 kernel: usb usb1: Product: xHCI Host Controller
Apr 18 12:12:38 test01 kernel: usb usb1: Manufacturer: Linux 5.10.29 xhci-hcd
Apr 18 12:12:38 test01 kernel: usb usb1: SerialNumber: 0000:02:00.0
Apr 18 12:12:38 test01 kernel: hub 1-0:1.0: USB hub found
Apr 18 12:12:38 test01 kernel: hub 1-0:1.0: 15 ports detected
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: xHCI Host Controller
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: new USB bus registered, assigned bus number 2
Apr 18 12:12:38 test01 kernel: xhci_hcd 0000:02:00.0: Host supports USB 3.0 SuperSpeed
Apr 18 12:12:38 test01 kernel: usb usb2: We don't know the algorithms for LPM for this host, disabling LPM.
Apr 18 12:12:38 test01 kernel: usb usb2: New USB device found, idVendor=1d6b, idProduct=0003, bcdDevice= 5.10
Apr 18 12:12:38 test01 kernel: usb usb2: New USB device strings: Mfr=3, Product=2, SerialNumber=1
Apr 18 12:12:38 test01 kernel: usb usb2: Product: xHCI Host Controller
Apr 18 12:12:38 test01 kernel: usb usb2: Manufacturer: Linux 5.10.29 xhci-hcd
Apr 18 12:12:38 test01 kernel: usb usb2: SerialNumber: 0000:02:00.0
Apr 18 12:12:38 test01 kernel: hub 2-0:1.0: USB hub found
Apr 18 12:12:38 test01 kernel: hub 2-0:1.0: 15 ports detected
Apr 18 12:12:38 test01 kernel: scsi host0: ahci
Apr 18 12:12:38 test01 kernel: scsi host1: ahci
Apr 18 12:12:38 test01 kernel: scsi host2: ahci
Apr 18 12:12:38 test01 kernel: scsi host3: ahci
Apr 18 12:12:38 test01 kernel: scsi host4: ahci
Apr 18 12:12:38 test01 kernel: scsi host5: ahci
Apr 18 12:12:38 test01 kernel: ata1: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d100 irq 38
Apr 18 12:12:38 test01 kernel: ata2: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d180 irq 38
Apr 18 12:12:38 test01 kernel: ata3: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d200 irq 38
Apr 18 12:12:38 test01 kernel: ata4: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d280 irq 38
Apr 18 12:12:38 test01 kernel: ata5: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d300 irq 38
Apr 18 12:12:38 test01 kernel: ata6: SATA max UDMA/133 abar m4096@0xfce1d000 port 0xfce1d380 irq 38
Apr 18 12:12:38 test01 kernel: ata5: SATA link down (SStatus 0 SControl 300)
Apr 18 12:12:38 test01 kernel: ata6: SATA link down (SStatus 0 SControl 300)
Apr 18 12:12:38 test01 kernel: ata3: SATA link down (SStatus 0 SControl 300)
Apr 18 12:12:38 test01 kernel: ata4: SATA link down (SStatus 0 SControl 300)
Apr 18 12:12:38 test01 kernel: ata2: SATA link down (SStatus 0 SControl 300)
Apr 18 12:12:38 test01 kernel: ata1: SATA link up 1.5 Gbps (SStatus 113 SControl 300)
Apr 18 12:12:38 test01 kernel: usb 1-1: new high-speed USB device number 2 using xhci_hcd
Apr 18 12:12:38 test01 kernel: ata1.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100
Apr 18 12:12:38 test01 kernel: ata1.00: applying bridge limits
Apr 18 12:12:38 test01 kernel: ata1.00: configured for UDMA/100
Apr 18 12:12:38 test01 kernel: scsi 0:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5
Apr 18 12:12:38 test01 kernel: sr 0:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray
Apr 18 12:12:38 test01 kernel: cdrom: Uniform CD-ROM driver Revision: 3.20
Apr 18 12:12:38 test01 kernel: sr 0:0:0:0: Attached scsi CD-ROM sr0
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] starting device mapper and LVM...
Apr 18 12:12:38 test01 kernel: usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00
Apr 18 12:12:38 test01 kernel: usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10
Apr 18 12:12:38 test01 kernel: usb 1-1: Product: QEMU USB Tablet
Apr 18 12:12:38 test01 kernel: usb 1-1: Manufacturer: QEMU
Apr 18 12:12:38 test01 kernel: usb 1-1: SerialNumber: 28754-0000:00:02.1:00.0-1
Apr 18 12:12:38 test01 kernel: hid: raw HID events driver (C) Jiri Kosina
Apr 18 12:12:38 test01 kernel: usbcore: registered new interface driver usbhid
Apr 18 12:12:38 test01 kernel: usbhid: USB HID core driver
Apr 18 12:12:38 test01 kernel: input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:02.1/0000:02:00.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2
Apr 18 12:12:38 test01 kernel: hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:02:00.0-1/input0
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] hwclock: settimeofday: Invalid argument
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] checking /dev/disk/by-uuid/d126b862-c1f0-4d84-ae51-c82cdbc86cd8...
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] fsck (busybox 1.32.1)
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-uuid/d126b862-c1f0-4d84-ae51-c82cdbc86cd8
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] nixos: recovering journal
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] nixos: clean, 161802/2621440 files, 1090299/10485504 blocks
Apr 18 12:12:38 test01 stage-1-init: [Sun Apr 18 12:12:37 UTC 2021] mounting /dev/disk/by-uuid/d126b862-c1f0-4d84-ae51-c82cdbc86cd8 on /...
Apr 18 12:12:38 test01 kernel: EXT4-fs (vda1): mounted filesystem with ordered data mode. Opts: (null)
Apr 18 12:12:38 test01 kernel: EXT4-fs (vda1): re-mounted. Opts: (null)
Apr 18 12:12:38 test01 unknown: booting system configuration /nix/store/fgi3adlp2iv9gs9hlxkdk8isn8d57a0a-nixos-system-test01-21.05pre-git
Apr 18 12:12:38 test01 stage-2-init: running activation script...
Apr 18 12:12:38 test01 stage-2-init: setting up /etc...
Apr 18 12:12:38 test01 kernel: pcieport 0000:00:02.6: pciehp: Slot(0-6): No device found
Apr 18 12:12:38 test01 systemd[1]: Inserted module 'autofs4'
Apr 18 12:12:38 test01 systemd[1]: systemd 248 running in system mode. (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL -ELFUTILS -FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB -ZSTD -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)
Apr 18 12:12:38 test01 systemd[1]: Detected virtualization kvm.
Apr 18 12:12:38 test01 systemd[1]: Detected architecture x86-64.
Apr 18 12:12:38 test01 systemd[1]: Queued start job for default target Multi-User System.
Apr 18 12:12:38 test01 systemd[1]: Created slice system-modprobe.slice.
Apr 18 12:12:38 test01 systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
Apr 18 12:12:38 test01 systemd[1]: Reached target Local Encrypted Volumes.
Apr 18 12:12:38 test01 systemd[1]: Reached target Paths.
Apr 18 12:12:38 test01 systemd[1]: Reached target Slices.
Apr 18 12:12:38 test01 systemd[1]: Reached target Swap.
Apr 18 12:12:38 test01 systemd[1]: Listening on Process Core Dump Socket.
Apr 18 12:12:38 test01 systemd[1]: Listening on Journal Audit Socket.
Apr 18 12:12:38 test01 systemd[1]: Listening on Journal Socket (/dev/log).
Apr 18 12:12:38 test01 systemd[1]: Listening on Journal Socket.
Apr 18 12:12:38 test01 systemd[1]: Listening on udev Control Socket.
Apr 18 12:12:38 test01 systemd[1]: Listening on udev Kernel Socket.
Apr 18 12:12:38 test01 systemd[1]: Mounting Huge Pages File System...
Apr 18 12:12:38 test01 systemd[1]: Mounting POSIX Message Queue File System...
Apr 18 12:12:38 test01 systemd[1]: Mounting Kernel Debug File System...
Apr 18 12:12:38 test01 systemd[1]: Started Early root shell on /dev/tty9 FOR DEBUGGING ONLY.
Apr 18 12:12:38 test01 systemd[1]: Starting Create list of static device nodes for the current kernel...
Apr 18 12:12:38 test01 systemd[1]: Starting Load Kernel Module configfs...
Apr 18 12:12:38 test01 systemd[1]: Starting Load Kernel Module fuse...
Apr 18 12:12:38 test01 systemd[1]: Condition check resulted in File System Check on Root Device being skipped.
Apr 18 12:12:38 test01 systemd[1]: Starting Journal Service...
Apr 18 12:12:38 test01 systemd[1]: Starting Load Kernel Modules...
Apr 18 12:12:38 test01 systemd[1]: Starting Remount Root and Kernel File Systems...
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.516:2): prog-id=30 op=LOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.520:3): prog-id=31 op=LOAD
Apr 18 12:12:38 test01 kernel: fuse: init (API version 7.32)
Apr 18 12:12:38 test01 systemd[1]: Starting Coldplug All udev Devices...
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.535:4): prog-id=32 op=LOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.538:5): prog-id=33 op=LOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.538:6): prog-id=34 op=LOAD
Apr 18 12:12:38 test01 systemd[1]: Starting Rule-based Manager for Device Events and Files...
Apr 18 12:12:38 test01 kernel: EXT4-fs (vda1): re-mounted. Opts: (null)
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.550:7): prog-id=5 op=UNLOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.550:8): prog-id=6 op=UNLOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.551:9): prog-id=35 op=LOAD
Apr 18 12:12:38 test01 kernel: audit: type=1334 audit(1618747958.552:10): prog-id=36 op=LOAD
Apr 18 12:12:38 test01 systemd[1]: Mounted Huge Pages File System.
Apr 18 12:12:38 test01 systemd[1]: Mounted POSIX Message Queue File System.
Apr 18 12:12:38 test01 systemd[1]: Mounted Kernel Debug File System.
Apr 18 12:12:38 test01 systemd[1]: Finished Create list of static device nodes for the current kernel.
Apr 18 12:12:38 test01 systemd[1]: modprobe@configfs.service: Deactivated successfully.
Apr 18 12:12:38 test01 systemd[1]: Finished Load Kernel Module configfs.
Apr 18 12:12:38 test01 systemd[1]: modprobe@fuse.service: Deactivated successfully.
Apr 18 12:12:38 test01 systemd[1]: Finished Load Kernel Module fuse.
Apr 18 12:12:38 test01 systemd[1]: Finished Remount Root and Kernel File Systems.
Apr 18 12:12:38 test01 systemd[1]: Reached target Local File Systems (Pre).
Apr 18 12:12:38 test01 systemd[1]: Reached target Local File Systems.
Apr 18 12:12:38 test01 systemd[1]: Mounting FUSE Control File System...
Apr 18 12:12:38 test01 systemd[1]: Mounting Kernel Configuration File System...
Apr 18 12:12:38 test01 systemd[1]: Starting Load/Save Random Seed...
Apr 18 12:12:38 test01 systemd[1]: Started Rule-based Manager for Device Events and Files.
Apr 18 12:12:38 test01 systemd[1]: Mounted FUSE Control File System.
Apr 18 12:12:38 test01 systemd[1]: Mounted Kernel Configuration File System.
Apr 18 12:12:38 test01 systemd[1]: Finished Load/Save Random Seed.
Apr 18 12:12:38 test01 systemd-journald[439]: Journal started
Apr 18 12:12:38 test01 systemd-journald[439]: Runtime Journal (/run/log/journal/24f9cf22258f4c7494007d4c8eafb959) is 8.0M, max 73.2M, 65.2M free.
Apr 18 12:12:38 test01 systemd[1]: Started Journal Service.
Apr 18 12:12:38 test01 audit: BPF prog-id=30 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=31 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=32 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=33 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=34 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=5 op=UNLOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=6 op=UNLOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=35 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=36 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=3 op=UNLOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=4 op=UNLOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=37 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=38 op=LOAD
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_STOP pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit: BPF prog-id=39 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=40 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=41 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=42 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=43 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=44 op=LOAD
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-udevd comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-random-seed comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journald comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 systemd-journald[439]: Time spent on flushing to /var/log/journal/24f9cf22258f4c7494007d4c8eafb959 is 18.464ms for 661 entries.
Apr 18 12:12:38 test01 systemd-journald[439]: System Journal (/var/log/journal/24f9cf22258f4c7494007d4c8eafb959) is 208.0M, max 3.9G, 3.7G free.
Apr 18 12:12:38 test01 kernel: bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
Apr 18 12:12:38 test01 kernel: tun: Universal TUN/TAP device driver, 1.6
Apr 18 12:12:38 test01 audit: BPF prog-id=45 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=46 op=LOAD
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-udev-trigger comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 systemd-udevd[445]: /nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/udev/rules.d/50-udev-default.rules:42 Unknown group 'sgx', ignoring
Apr 18 12:12:38 test01 systemd[1]: Starting Flush Journal to Persistent Storage...
Apr 18 12:12:38 test01 systemd[1]: Finished Coldplug All udev Devices.
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'kvm_intel'
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-journal-flush comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit: BPF prog-id=47 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=48 op=LOAD
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'bridge'
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'macvlan'
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'tap'
Apr 18 12:12:38 test01 systemd[1]: Finished Flush Journal to Persistent Storage.
Apr 18 12:12:38 test01 systemd[1]: Starting Create Volatile Files and Directories...
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'tun'
Apr 18 12:12:38 test01 systemd-modules-load[440]: Inserted module 'loop'
Apr 18 12:12:38 test01 kernel: loop: module loaded
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-modules-load comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 systemd[1]: Finished Load Kernel Modules.
Apr 18 12:12:38 test01 audit: BPF prog-id=49 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=50 op=LOAD
Apr 18 12:12:38 test01 systemd[1]: Starting Firewall...
Apr 18 12:12:38 test01 audit: BPF prog-id=51 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=52 op=LOAD
Apr 18 12:12:38 test01 systemd[1]: Starting Apply Kernel Variables...
Apr 18 12:12:38 test01 systemd[1]: Finished Create Volatile Files and Directories.
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-tmpfiles-setup comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 systemd[1]: Condition check resulted in Rebuild Journal Catalog being skipped.
Apr 18 12:12:38 test01 audit: BPF prog-id=53 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=54 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=55 op=LOAD
Apr 18 12:12:38 test01 audit[466]: NETFILTER_CFG table=filter family=2 entries=0 op=xt_register pid=466 subj=kernel comm="modprobe"
Apr 18 12:12:38 test01 systemd[1]: Starting Network Time Synchronization...
Apr 18 12:12:38 test01 systemd[1]: Condition check resulted in Update is Completed being skipped.
Apr 18 12:12:38 test01 audit: BPF prog-id=56 op=LOAD
Apr 18 12:12:38 test01 audit: BPF prog-id=57 op=LOAD
Apr 18 12:12:38 test01 systemd[1]: Starting Update UTMP about System Boot/Shutdown...
Apr 18 12:12:38 test01 systemd[1]: Finished Apply Kernel Variables.
Apr 18 12:12:38 test01 audit[471]: SYSTEM_BOOT pid=471 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg=' comm="systemd-update-utmp" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd-update-utmp" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 audit[472]: NETFILTER_CFG table=filter family=10 entries=0 op=xt_register pid=472 subj=kernel comm="modprobe"
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-sysctl comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:38 test01 kernel: input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3
Apr 18 12:12:38 test01 systemd[1]: Finished Update UTMP about System Boot/Shutdown.
Apr 18 12:12:38 test01 kernel: ACPI: Power Button [PWRF]
Apr 18 12:12:38 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-update-utmp comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:39 test01 audit[499]: NETFILTER_CFG table=filter family=2 entries=4 op=xt_replace pid=499 subj=kernel comm="iptables"
Apr 18 12:12:39 test01 audit[500]: NETFILTER_CFG table=filter family=10 entries=4 op=xt_replace pid=500 subj=kernel comm="ip6tables"
Apr 18 12:12:39 test01 systemd[1]: Started Network Time Synchronization.
Apr 18 12:12:39 test01 systemd[1]: Reached target System Initialization.
Apr 18 12:12:39 test01 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-timesyncd comm="systemd" exe="/nix/store/i5h8q3vla1hb0dq719583214dvj670zs-systemd-248/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'
Apr 18 12:12:39 test01 systemd[1]: Started Daily Cleanup of Temporary Directories.
Apr 18 12:12:39 test01 systemd[1]: Reached target Timers.
Apr 18 12:12:39 test01 systemd[1]: Listening on Nix Daemon Socket.
Apr 18 12:12:39 test01 systemd[1]: Reached target Sockets.
Apr 18 12:12:39 test01 systemd[1]: Reached target Basic System.
Apr 18 12:12:39 test01 systemd[1]: Reached target Multi-User System.
Apr 18 12:12:39 test01 audit[501]: NETFILTER_CFG table=filter family=2 entries=6 op=xt_replace pid=501 subj=kernel comm="iptables"
Apr 18 12:12:39 test01 audit: BPF prog-id=58 op=LOAD
Apr 18 12:12:39 test01 audit: BPF prog-id=59 op=LOAD
Apr 18 12:12:39 test01 audit[503]: NETFILTER_CFG table=filter family=10 entries=6 op=xt_replace pid=503 subj=kernel comm="ip6tables"
Apr 18 12:12:39 test01 systemd[1]: Starting Kernel Auditing...
Apr 18 12:12:39 test01 audit[505]: NETFILTER_CFG table=filter family=2 entries=7 op=xt_replace pid=505 subj=kernel comm="iptables"
Apr 18 12:12:39 test01 audit[508]: NETFILTER_CFG table=filter family=10 entries=7 op=xt_replace pid=508 subj=kernel comm="ip6tables"
Apr 18 12:12:39 test01 audit[510]: NETFILTER_CFG table=filter family=2 entries=9 op=xt_replace pid=510 subj=kernel comm="iptables"
Apr 18 12:12:39 test01 3jx6mcynmg0lgmksg39h4mc03ynwi5jc-audit-disable[506]: No rules
Apr 18 12:12:39 test01 audit: CONFIG_CHANGE op=set audit_enabled=0 old=1 auid=4294967295 ses=4294967295 subj=kernel res=1
Apr 18 12:12:39 test01 systemd[1]: Finished Kernel Auditing.
Apr 18 12:12:39 test01 systemd-udevd[495]: Using default interface naming scheme 'v247'.
Apr 18 12:12:39 test01 systemd-udevd[495]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Apr 18 12:12:39 test01 kernel: Linux agpgart interface v0.103
Apr 18 12:12:39 test01 kernel: lpc_ich 0000:00:1f.0: I/O space for GPIO uninitialized
Apr 18 12:12:39 test01 kernel: i801_smbus 0000:00:1f.3: SMBus using PCI interrupt
Apr 18 12:12:39 test01 kernel: i2c i2c-0: 1/1 memory slots populated (from DMI)
Apr 18 12:12:39 test01 kernel: i2c i2c-0: Memory type 0x07 not supported yet, not instantiating SPD
Apr 18 12:12:39 test01 kernel: mousedev: PS/2 mouse device common for all mice
Apr 18 12:12:39 test01 systemd[1]: Finished Firewall.
Apr 18 12:12:39 test01 systemd[1]: Reached target Network (Pre).
Apr 18 12:12:39 test01 systemd[1]: Startup finished in 1.640s (kernel) + 1.127s (userspace) = 2.768s.
Apr 18 12:12:39 test01 systemd-udevd[490]: ethtool: autonegotiation is unset or enabled, the speed and duplex are not writable.
Apr 18 12:12:39 test01 kernel: cryptd: max_cpu_qlen set to 1000
Apr 18 12:12:39 test01 kernel: AVX2 version of gcm_enc/dec engaged.
Apr 18 12:12:39 test01 kernel: AES CTR mode by8 optimization enabled
Apr 18 12:12:39 test01 kernel: iTCO_wdt: Intel TCO WatchDog Timer Driver v1.11
Apr 18 12:12:39 test01 kernel: iTCO_wdt: Found a ICH9 TCO device (Version=2, TCOBASE=0x0660)
Apr 18 12:12:39 test01 kernel: iTCO_wdt: initialized. heartbeat=30 sec (nowayout=0)
Apr 18 12:12:39 test01 kernel: intel_pmc_core intel_pmc_core.0:  initialized
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0: autoconfig for Generic: line_outs=1 (0x3/0x0/0x0/0x0/0x0) type:line
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0:    speaker_outs=0 (0x0/0x0/0x0/0x0/0x0)
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0:    hp_outs=0 (0x0/0x0/0x0/0x0/0x0)
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0:    mono: mono_out=0x0
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0:    inputs:
Apr 18 12:12:39 test01 kernel: snd_hda_codec_generic hdaudioC0D0:      Line=0x5
Apr 18 12:12:39 test01 systemd[1]: Reached target Sound Card.
Apr 18 12:12:39 test01 kernel: PCI Interrupt Link [GSIF] enabled at IRQ 21
Apr 18 12:12:39 test01 kernel: qxl 0000:00:01.0: vgaarb: deactivate vga console
Apr 18 12:12:39 test01 kernel: Console: switching to colour dummy device 80x25
Apr 18 12:12:39 test01 kernel: [drm] Device Version 0.0
Apr 18 12:12:39 test01 kernel: [drm] Compression level 0 log level 0
Apr 18 12:12:39 test01 kernel: [drm] 12286 io pages at offset 0x1000000
Apr 18 12:12:39 test01 kernel: [drm] 16777216 byte draw area at offset 0x0
Apr 18 12:12:39 test01 kernel: [drm] RAM header offset: 0x3ffe000
Apr 18 12:12:39 test01 kernel: [TTM] Zone  kernel: Available graphics memory: 1501114 KiB
Apr 18 12:12:39 test01 kernel: [TTM] Initializing pool allocator
Apr 18 12:12:39 test01 kernel: [TTM] Initializing DMA pool allocator
Apr 18 12:12:39 test01 kernel: [drm] qxl: 16M of VRAM memory size
Apr 18 12:12:39 test01 kernel: [drm] qxl: 63M of IO pages memory ready (VRAM domain)
Apr 18 12:12:39 test01 kernel: [drm] qxl: 64M of Surface memory size
Apr 18 12:12:39 test01 kernel: [drm] slot 0 (main): base 0xf4000000, size 0x03ffe000
Apr 18 12:12:39 test01 kernel: [drm] slot 1 (surfaces): base 0xf8000000, size 0x04000000
Apr 18 12:12:39 test01 kernel: [drm] Initialized qxl 0.1.0 20120117 for 0000:00:01.0 on minor 0
Apr 18 12:12:39 test01 kernel: fbcon: qxldrmfb (fb0) is primary device
Apr 18 12:12:39 test01 kernel: Console: switching to colour frame buffer device 128x48
Apr 18 12:12:39 test01 kernel: qxl 0000:00:01.0: [drm] fb0: qxldrmfb frame buffer device
Apr 18 12:12:40 test01 kernel: input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
Apr 18 12:13:39 test01 systemd[1]: Created slice system-autovt.slice.
Apr 18 12:13:39 test01 systemd[1]: Created slice User and Session Slice.
Apr 18 12:13:39 test01 systemd[1]: Started Forward Password Requests to Wall Directory Watch.
Apr 18 12:13:39 test01 systemd[1]: Reached target Containers.
Apr 18 12:13:39 test01 systemd[1]: Reached target All Network Interfaces (deprecated).
Apr 18 12:13:39 test01 systemd[1]: Reached target Remote File Systems.
Apr 18 12:13:39 test01 systemd[1]: Listening on D-Bus System Message Bus Socket.
Apr 18 12:13:39 test01 systemd[1]: Starting DHCP Client...
Apr 18 12:13:39 test01 systemd[1]: Starting Load Kernel Module drm...
Apr 18 12:13:39 test01 systemd[1]: Starting Address configuration of enp1s0...
Apr 18 12:13:39 test01 dhcpcd[691]: dev: loaded udev
Apr 18 12:13:39 test01 systemd[1]: Starting Name Service Cache Daemon...
Apr 18 12:13:39 test01 systemd[1]: Started Reset console on configuration changes.
Apr 18 12:13:39 test01 kernel: 8021q: 802.1Q VLAN Support v1.8
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/passwd` (1)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/group` (3)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/hosts` (4)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/resolv.conf` (5)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/services` (6)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring file `/etc/netgroup` (7)
Apr 18 12:13:39 test01 nscd[702]: 702 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 systemd[1]: Starting resolvconf update...
Apr 18 12:13:39 test01 kernel: 8021q: adding VLAN 0 to HW filter on device enp1s0
Apr 18 12:13:39 test01 systemd[1]: Starting Create Static Device Nodes in /dev...
Apr 18 12:13:39 test01 systemd[1]: modprobe@drm.service: Deactivated successfully.
Apr 18 12:13:39 test01 systemd[1]: Finished Load Kernel Module drm.
Apr 18 12:13:39 test01 systemd[1]: Finished Address configuration of enp1s0.
Apr 18 12:13:39 test01 systemd[1]: Finished Create Static Device Nodes in /dev.
Apr 18 12:13:39 test01 systemd[1]: Started Name Service Cache Daemon.
Apr 18 12:13:39 test01 systemd[1]: Reached target Host and Network Name Lookups.
Apr 18 12:13:39 test01 systemd[1]: Reached target User and Group Name Lookups.
Apr 18 12:13:39 test01 systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
Apr 18 12:13:39 test01 systemd[1]: Started D-Bus System Message Bus.
Apr 18 12:13:39 test01 systemd[1]: Starting Networking Setup...
Apr 18 12:13:39 test01 systemd[1]: Starting User Login Management...
Apr 18 12:13:39 test01 nscd[702]: 702 monitored file `/etc/resolv.conf` was written to
Apr 18 12:13:39 test01 systemd-logind[729]: New seat seat0.
Apr 18 12:13:39 test01 systemd-logind[729]: Watching system buttons on /dev/input/event2 (Power Button)
Apr 18 12:13:39 test01 systemd-logind[729]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
Apr 18 12:13:39 test01 systemd[1]: Started User Login Management.
Apr 18 12:13:39 test01 systemd[1]: Stopping Name Service Cache Daemon...
Apr 18 12:13:39 test01 systemd[1]: nscd.service: Deactivated successfully.
Apr 18 12:13:39 test01 systemd[1]: Stopped Name Service Cache Daemon.
Apr 18 12:13:39 test01 systemd[1]: Starting Name Service Cache Daemon...
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/passwd` (1)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/group` (3)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/hosts` (4)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/resolv.conf` (5)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/services` (6)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring file `/etc/netgroup` (7)
Apr 18 12:13:39 test01 nscd[765]: 765 monitoring directory `/etc` (2)
Apr 18 12:13:39 test01 systemd[1]: Started Name Service Cache Daemon.
Apr 18 12:13:39 test01 systemd[1]: Finished resolvconf update.
Apr 18 12:13:39 test01 kernel: cfg80211: Loading compiled-in X.509 certificates for regulatory database
Apr 18 12:13:39 test01 kernel: cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
Apr 18 12:13:39 test01 kernel: platform regulatory.0: Direct firmware load for regulatory.db failed with error -2
Apr 18 12:13:39 test01 kernel: cfg80211: failed to load regulatory.db
Apr 18 12:13:39 test01 dhcpcd[691]: DUID ___
Apr 18 12:13:39 test01 dhcpcd[691]: enp1s0: IAID ___
Apr 18 12:13:39 test01 dhcpcd[691]: enp1s0: adding address ___
Apr 18 12:13:39 test01 dhcpcd[691]: enp1s0: rebinding lease of ___
Apr 18 12:13:39 test01 kernel: NET: Registered protocol family 17
Apr 18 12:13:39 test01 dhcpcd[691]: enp1s0: probing address ___
Apr 18 12:13:39 test01 dhcpcd[691]: enp1s0: soliciting an IPv6 router
Apr 18 12:13:40 test01 systemd[1]: Finished Networking Setup.
Apr 18 12:13:40 test01 systemd[1]: Starting Extra networking commands....
Apr 18 12:13:40 test01 systemd[1]: Finished Extra networking commands..
Apr 18 12:13:40 test01 systemd[1]: Reached target Network.
Apr 18 12:13:40 test01 systemd[1]: Starting SSH Daemon...
Apr 18 12:13:40 test01 systemd[1]: Starting Permit User Sessions...
Apr 18 12:13:40 test01 systemd[1]: Finished Permit User Sessions.
Apr 18 12:13:40 test01 systemd[1]: Started Getty on tty1.
Apr 18 12:13:40 test01 systemd[1]: Reached target Login Prompts.
Apr 18 12:13:40 test01 systemd[1]: Started SSH Daemon.
Apr 18 12:13:40 test01 sshd[830]: Server listening on 0.0.0.0 port 22.
Apr 18 12:13:40 test01 sshd[830]: Server listening on :: port 22.
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: Router Advertisement from ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding address ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding address ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding route to ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding route to ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: requesting DHCPv6 information
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding default route via ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: Router Advertisement from ___
Apr 18 12:13:40 test01 dhcpcd[691]: enp1s0: adding address ____
Apr 18 12:13:41 test01 nscd[765]: 765 monitored file `/etc/resolv.conf` was written to
Apr 18 12:13:41 test01 systemd[1]: Stopping Name Service Cache Daemon...
Apr 18 12:13:41 test01 systemd[1]: nscd.service: Deactivated successfully.
Apr 18 12:13:41 test01 systemd[1]: Stopped Name Service Cache Daemon.
Apr 18 12:13:41 test01 systemd[1]: Starting Name Service Cache Daemon...
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/passwd` (1)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/group` (3)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/hosts` (4)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/resolv.conf` (5)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/services` (6)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring file `/etc/netgroup` (7)
Apr 18 12:13:41 test01 nscd[876]: 876 monitoring directory `/etc` (2)
Apr 18 12:13:41 test01 systemd[1]: Started Name Service Cache Daemon.
Apr 18 12:13:41 test01 dhcpcd[691]: forked to background, child pid 945
Apr 18 12:13:41 test01 systemd[1]: Started DHCP Client.
Apr 18 12:13:41 test01 systemd[1]: Reached target Network is Online.
Apr 18 12:13:41 test01 systemd[1]: Reached target Multi-User System.
Apr 18 12:13:45 test01 dhcpcd[945]: enp1s0: leased 10.84.79.122 for 320 seconds
Apr 18 12:13:45 test01 dhcpcd[945]: enp1s0: adding route to 10.84.64.0/20
Apr 18 12:13:45 test01 dhcpcd[945]: enp1s0: adding default route via 10.84.78.1
Apr 18 12:13:45 test01 nscd[876]: 876 monitored file `/etc/resolv.conf` was written to
Apr 18 12:13:45 test01 systemd[1]: Stopping Name Service Cache Daemon...
Apr 18 12:13:45 test01 systemd[1]: nscd.service: Deactivated successfully.
Apr 18 12:13:45 test01 systemd[1]: Stopped Name Service Cache Daemon.
Apr 18 12:13:45 test01 systemd[1]: Starting Name Service Cache Daemon...
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/passwd` (1)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/group` (3)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/hosts` (4)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/resolv.conf` (5)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/services` (6)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring file `/etc/netgroup` (7)
Apr 18 12:13:45 test01 nscd[1015]: 1015 monitoring directory `/etc` (2)
Apr 18 12:13:45 test01 systemd[1]: Started Name Service Cache Daemon.
Apr 18 12:13:51 test01 sshd[1034]: Connection from ___
Apr 18 12:13:51 test01 sshd[1034]: Accepted key ___
Apr 18 12:13:51 test01 sshd[1034]: Postponed publickey __
Apr 18 12:13:51 test01 sshd[1034]: Accepted key ___
Apr 18 12:13:51 test01 sshd[1034]: Accepted publickey ___
Apr 18 12:13:51 test01 sshd[1034]: pam_unix(sshd:session): session opened for user root(uid=0) by (uid=0)
Apr 18 12:13:51 test01 systemd-logind[729]: New session 1 of user root.
Apr 18 12:13:51 test01 systemd[1]: Created slice user-0.slice.
Apr 18 12:13:51 test01 systemd[1]: Starting User Runtime Directory /run/user/0...
Apr 18 12:13:51 test01 systemd[1]: Finished User Runtime Directory /run/user/0.
Apr 18 12:13:51 test01 systemd[1]: Starting User Manager for UID 0...
Apr 18 12:13:51 test01 systemd[1037]: pam_unix(systemd-user:session): session opened for user root(uid=0) by (uid=0)
Apr 18 12:13:51 test01 systemd[1037]: Queued start job for default target Main User Target.
Apr 18 12:13:51 test01 systemd[1037]: Created slice User Application Slice.
Apr 18 12:13:51 test01 systemd[1037]: Reached target Paths.
Apr 18 12:13:51 test01 systemd[1037]: Reached target Timers.
Apr 18 12:13:51 test01 systemd[1037]: Starting D-Bus User Message Bus Socket.
Apr 18 12:13:51 test01 systemd[1037]: Listening on D-Bus User Message Bus Socket.
Apr 18 12:13:51 test01 systemd[1037]: Reached target Sockets.
Apr 18 12:13:51 test01 systemd[1037]: Reached target Basic System.
Apr 18 12:13:51 test01 systemd[1]: Started User Manager for UID 0.
Apr 18 12:13:51 test01 systemd[1]: Started Session 1 of user root.
Apr 18 12:13:51 test01 systemd[1037]: Reached target Main User Target.
Apr 18 12:13:51 test01 systemd[1037]: Startup finished in 63ms.
Apr 18 12:13:51 test01 sshd[1034]: Starting session: shell on pts/0 for root from ___
Apr 18 12:14:09 test01 systemd-timesyncd[468]: Initial synchronization to time server [2001:638:502:c015::232]:123 (2.nixos.pool.ntp.org).
Apr 18 12:17:23 test01 sshd[1034]: Received disconnect from ___
Apr 18 12:17:23 test01 sshd[1034]: Disconnected from user root ___
Apr 18 12:17:23 test01 sshd[1034]: pam_unix(sshd:session): session closed for user root
Apr 18 12:17:23 test01 systemd-logind[729]: Session 1 logged out. Waiting for processes to exit.
Apr 18 12:17:23 test01 systemd[1]: session-1.scope: Deactivated successfully.
Apr 18 12:17:23 test01 systemd-logind[729]: Removed session 1.
```

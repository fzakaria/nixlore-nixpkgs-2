From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Sun, 24 Jul 2022 18:51:43 +0000
Message-ID: <178873.c1193373706@nixpkgs.nixlore.dev>
In-Reply-To: <178873@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#issuecomment-1193373706
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the log
<pre>
Machine state will be reset. To keep it, pass --keep-vm-state
[1m[32mstart all VLans[0m
start vlan
running vlan (pid 7)
(finished: start all VLans, in 0.01 seconds)
[1m[32mrun the VM test script[0m
additionally exposed symbols:
    client1, client2, server,
    vlan1,
    start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, Machine
[1m[32mstart all VMs[0m
client1: starting vm
[2mclient1 # Formatting '/build/vm-state-client1/client1.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16[0m
client1: [1m[32mwaiting for monitor prompt[0m
(finished: waiting for monitor prompt, in 0.00 seconds)
client1: QEMU running (pid 8)
client2: starting vm
[2mclient2 # Formatting '/build/vm-state-client2/client2.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16[0m
client2: [1m[32mwaiting for monitor prompt[0m
(finished: waiting for monitor prompt, in 0.00 seconds)
client2: QEMU running (pid 19)
server: starting vm
[2mclient1 # c[?7l[2J[0mSeaBIOS (version rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org)[0m
server: [1m[32mwaiting for monitor prompt[0m
[2mserver # Formatting '/build/vm-state-server/server.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16[0m
(finished: waiting for monitor prompt, in 0.00 seconds)
server: QEMU running (pid 30)
(finished: start all VMs, in 0.20 seconds)
[1m[32msubtest: start seaf-server[0m
server: [1m[32mwaiting for unit seaf-server.service[0m
server: [1m[32mwaiting for the VM to finish booting[0m
[2mclient2 # c[?7l[2J[0mSeaBIOS (version rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org)[0m
[2mclient1 # [0m
[2mclient1 # [0m
[2mclient1 # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF90DB0+3FEF0DB0 CA00[0m
[2mclient1 # Press Ctrl-B to configure iPXE (PCI 00:03.0)...[0m
[2mclient1 # [0m
[2mclient1 # [0m
[2mclient1 # [0m
[2mclient1 # [0m
[2mclient1 # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF90DB0 3FEF0DB0 CB00[0m
[2mclient1 # Press Ctrl-B to configure iPXE (PCI 00:09.0)...[0m
[2mclient1 # [0m
[2mclient1 # [0m
[2mclient1 # Booting from ROM...[0m
[2mclient1 # Probing EDD (edd=off to disable)... ok[0m
[2mserver # c[?7l[2J[0mSeaBIOS (version rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org)[0m
[2mclient2 # [0m
[2mclient2 # [0m
[2mclient2 # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF90DB0+3FEF0DB0 CA00[0m
[2mclient2 # Press Ctrl-B to configure iPXE (PCI 00:03.0)...[0m
[2mclient2 # [0m
[2mclient2 # [0m
[2mclient2 # [0m
[2mclient2 # [0m
[2mclient2 # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF90DB0 3FEF0DB0 CB00[0m
[2mclient2 # Press Ctrl-B to configure iPXE (PCI 00:09.0)...[0m
[2mclient2 # [0m
[2mclient2 # [0m
[2mclient2 # Booting from ROM...[0m
[2mserver # [0m
[2mserver # [0m
[2mserver # iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+3FF90DB0+3FEF0DB0 CA00[0m
[2mserver # Press Ctrl-B to configure iPXE (PCI 00:03.0)...[0m
[2mserver # [0m
[2mserver # [0m
[2mserver # [0m
[2mserver # [0m
[2mserver # iPXE (http://ipxe.org) 00:09.0 CB00 PCI2.10 PnP PMM 3FF90DB0 3FEF0DB0 CB00[0m
[2mserver # Press Ctrl-B to configure iPXE (PCI 00:09.0)...[0m
[2mserver # [0m
[2mserver # [0m
[2mserver # Booting from ROM...[0m
[2mclient1 # c[?7l[2J[    0.000000] Linux version 5.15.49 (nixbld@localhost) (gcc (GCC) 11.3.0, GNU ld (GNU Binutils) 2.38) #1-NixOS SMP Wed Jun 22 12:22:05 UTC 2022[0m
[2mclient1 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/a4ffbvvpm2rbpj4qqvw9rnz54d0nxnmn-nixos-system-client1-22.11.git.efea022d6feM/init regInfo=/nix/store/vlsb6jx5y8silnm73agibm698ppg41lg-closure-info/registration console=ttyS0[0m
[2mclient1 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'[0m
[2mclient1 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'[0m
[2mclient1 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'[0m
[2mclient1 # [    0.000000] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256[0m
[2mclient1 # [    0.000000] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.[0m
[2mclient1 # [    0.000000] signal: max sigframe size: 1776[0m
[2mclient1 # [    0.000000] BIOS-provided physical RAM map:[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved[0m
[2mclient1 # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved[0m
[2mclient1 # [    0.000000] NX (Execute Disable) protection: active[0m
[2mclient1 # [    0.000000] SMBIOS 2.8 present.[0m
[2mclient1 # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org 04/01/2014[0m
[2mclient1 # [    0.000000] Hypervisor detected: KVM[0m
[2mclient1 # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00[0m
[2mclient1 # [    0.000000] kvm-clock: cpu 0, msr 2f793001, primary cpu clock[0m
[2mclient1 # [    0.000002] kvm-clock: using sched offset of 345742245 cycles[0m
[2mclient1 # [    0.000007] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns[0m
[2mclient1 # [    0.000015] tsc: Detected 1799.585 MHz processor[0m
[2mclient1 # [    0.000561] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000[0m
[2mclient1 # [    0.000822] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT[0m
[2mclient1 # [    0.002913] found SMP MP-table at [mem 0x000f5b50-0x000f5b5f][0m
[2mclient1 # [    0.003042] Using GB pages for direct mapping[0m
[2mclient1 # [    0.003258] RAMDISK: [mem 0x3f52d000-0x3ffcffff][0m
[2mclient1 # [    0.003299] ACPI: Early table checksum verification disabled[0m
[2mclient1 # [    0.003321] ACPI: RSDP 0x00000000000F5970 000014 (v00 BOCHS )[0m
[2mclient1 # [    0.003331] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003340] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003346] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003349] ACPI: FACS 0x000000003FFE0000 000040[0m
[2mclient1 # [    0.003351] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003355] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003357] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.003359] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b][0m
[2mclient1 # [    0.003376] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7][0m
[2mclient1 # [    0.003377] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f][0m
[2mclient1 # [    0.003378] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3][0m
[2mclient1 # [    0.003378] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b][0m
[2mclient1 # [    0.003379] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943][0m
[2mclient1 # [    0.003722] No NUMA configuration found[0m
[2mclient1 # [    0.003725] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff][0m
[2mclient1 # [    0.003735] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff][0m
[2mclient1 # [    0.003827] Zone ranges:[0m
[2mclient1 # [    0.003831]   DMA      [mem 0x0000000000001000-0x0000000000ffffff][0m
[2mclient1 # [    0.003836]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff][0m
[2mclient1 # [    0.003839]   Normal   empty[0m
[2mclient1 # [    0.003840]   Device   empty[0m
[2mclient1 # [    0.003840] Movable zone start for each node[0m
[2mclient1 # [    0.003842] Early memory node ranges[0m
[2mclient1 # [    0.003842]   node   0: [mem 0x0000000000001000-0x000000000009efff][0m
[2mclient1 # [    0.003846]   node   0: [mem 0x0000000000100000-0x000000003ffdafff][0m
[2mclient1 # [    0.003849] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff][0m
[2mclient1 # [    0.004362] On node 0, zone DMA: 1 pages in unavailable ranges[0m
[2mclient1 # [    0.004539] On node 0, zone DMA: 97 pages in unavailable ranges[0m
[2mclient1 # [    0.017644] On node 0, zone DMA32: 37 pages in unavailable ranges[0m
[2mclient1 # [    0.018122] ACPI: PM-Timer IO Port: 0x608[0m
[2mclient1 # [    0.018138] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])[0m
[2mclient1 # [    0.018199] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23[0m
[2mclient1 # [    0.018204] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)[0m
[2mclient1 # [    0.018206] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)[0m
[2mclient1 # [    0.018209] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)[0m
[2mclient1 # [    0.018213] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)[0m
[2mclient1 # [    0.018214] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)[0m
[2mclient1 # [    0.018216] ACPI: Using ACPI (MADT) for SMP configuration information[0m
[2mclient1 # [    0.018217] ACPI: HPET id: 0x8086a201 base: 0xfed00000[0m
[2mclient1 # [    0.018225] TSC deadline timer available[0m
[2mclient1 # [    0.018232] smpboot: Allowing 1 CPUs, 0 hotplug CPUs[0m
[2mclient1 # [    0.018316] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff][0m
[2mclient2 # Probing EDD (edd=off to disable)... oc[?7l[2J[0mk[    0.000000] Linux version 5.15.49 (nixbld@localhost) (gcc (GCC) 11.3.0, GNU ld (GNU Binutils) 2.38) #1-NixOS SMP Wed Jun 22 12:22:05 UTC 2022[0m
[2mclient1 # [    0.018319] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff][0m
[2mclient1 # [    0.018320] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff][0m
[2mclient1 # [    0.018321] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff][0m
[2mclient2 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/xg763vmq9vhyghi9n6jdzmr2fy3px9h1-nixos-system-client2-22.11.git.efea022d6feM/init regInfo=/nix/store/z6r13jcn2zg1xky7m6xfik0p89a71kxq-closure-info/registration console=ttyS0[0m
[2mclient1 # [    0.018324] [mem 0x40000000-0xfeffbfff] available for PCI devices[0m
[2mclient2 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'[0m
[2mclient1 # [    0.018327] Booting paravirtualized kernel on KVM[0m
[2mclient2 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'[0m
[2mclient1 # [    0.018342] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns[0m
[2mclient2 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'[0m
[2mclient2 # [    0.000000] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256[0m
[2mclient1 # [    0.021729] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1[0m
[2mclient1 # [    0.027056] percpu: Embedded 55 pages/cpu s186584 r8192 d30504 u2097152[0m
[2mclient2 # [    0.000000] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.[0m
[2mclient1 # [    0.027129] kvm-guest: setup async PF for cpu 0[0m
[2mclient2 # [    0.000000] signal: max sigframe size: 1776[0m
[2mclient1 # [    0.027133] kvm-guest: stealtime: cpu 0, msr 3e21c080[0m
[2mclient1 # [    0.027137] kvm-guest: PV spinlocks disabled, single CPU[0m
[2mclient1 # [    0.027160] Built 1 zonelists, mobility grouping on.  Total pages: 257755[0m
[2mclient1 # [    0.027161] Policy zone: DMA32[0m
[2mclient2 # [    0.000000] BIOS-provided physical RAM map:[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved[0m
[2mclient1 # [    0.027162] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/a4ffbvvpm2rbpj4qqvw9rnz54d0nxnmn-nixos-system-client1-22.11.git.efea022d6feM/init regInfo=/nix/store/vlsb6jx5y8silnm73agibm698ppg41lg-closure-info/registration console=ttyS0[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved[0m
[2mclient1 # [    0.027277] clocksource: clock= boot option is deprecated - use clocksource=xyz[0m
[2mclient2 # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved[0m
[2mclient2 # [    0.000000] NX (Execute Disable) protection: active[0m
[2mclient2 # [    0.000000] SMBIOS 2.8 present.[0m
[2mclient1 # [    0.027304] Unknown kernel command line parameters "regInfo=/nix/store/vlsb6jx5y8silnm73agibm698ppg41lg-closure-info/registration", will be passed to user space.[0m
[2mclient1 # [    0.027849] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)[0m
[2mclient2 # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org 04/01/2014[0m
[2mclient2 # [    0.000000] Hypervisor detected: KVM[0m
[2mclient1 # [    0.027985] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)[0m
[2mclient2 # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00[0m
[2mclient1 # [    0.028040] mem auto-init: stack:off, heap alloc:off, heap free:off[0m
[2mclient2 # [    0.000000] kvm-clock: cpu 0, msr a393001, primary cpu clock[0m
[2mclient2 # [    0.000004] kvm-clock: using sched offset of 351973483 cycles[0m
[2mclient1 # [    0.031154] Memory: 985208K/1048036K available (12295K kernel code, 2278K rwdata, 7300K rodata, 1772K init, 2616K bss, 62568K reserved, 0K cma-reserved)[0m
[2mclient2 # [    0.000011] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns[0m
[2mclient1 # [    0.031233] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1[0m
[2mclient2 # [    0.000021] tsc: Detected 1799.585 MHz processor[0m
[2mclient1 # [    0.031259] ftrace: allocating 35154 entries in 138 pages[0m
[2mclient2 # [    0.000643] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000[0m
[2mclient1 # [    0.045539] ftrace: allocated 138 pages with 3 groups[0m
[2mclient2 # [    0.000953] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT[0m
[2mclient1 # [    0.046822] rcu: Hierarchical RCU implementation.[0m
[2mclient1 # [    0.046829] rcu: 	RCU event tracing is enabled.[0m
[2mclient2 # [    0.003057] found SMP MP-table at [mem 0x000f5b50-0x000f5b5f][0m
[2mclient2 # [    0.003209] Using GB pages for direct mapping[0m
[2mclient1 # [    0.046833] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.[0m
[2mclient2 # [    0.003428] RAMDISK: [mem 0x3f52d000-0x3ffcffff][0m
[2mclient1 # [    0.046836] 	Trampoline variant of Tasks RCU enabled.[0m
[2mclient1 # [    0.046838] 	Rude variant of Tasks RCU enabled.[0m
[2mclient2 # [    0.003472] ACPI: Early table checksum verification disabled[0m
[2mclient1 # [    0.046839] 	Tracing variant of Tasks RCU enabled.[0m
[2mclient2 # [    0.003495] ACPI: RSDP 0x00000000000F5970 000014 (v00 BOCHS )[0m
[2mclient1 # [    0.046840] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.[0m
[2mclient2 # [    0.003505] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.046841] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1[0m
[2mclient2 # [    0.003513] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.049954] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16[0m
[2mclient1 # [    0.052182] random: crng init done[0m
[2mclient2 # [    0.003520] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.056105] Console: colour VGA+ 80x25[0m
[2mclient2 # [    0.003523] ACPI: FACS 0x000000003FFE0000 000040[0m
[2mclient1 # [    0.138060] printk: console [ttyS0] enabled[0m
[2mclient1 # [    0.138589] ACPI: Core revision 20210730[0m
[2mclient2 # [    0.003525] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.139222] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns[0m
[2mclient2 # [    0.003529] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.140267] APIC: Switch to symmetric I/O mode setup[0m
[2mclient2 # [    0.003531] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.141020] x2apic enabled[0m
[2mclient2 # [    0.003533] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b][0m
[2mclient1 # [    0.141624] Switched APIC routing to physical x2apic.[0m
[2mclient2 # [    0.003535] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7][0m
[2mclient1 # [    0.142753] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1[0m
[2mclient2 # [    0.003536] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f][0m
[2mclient2 # [    0.003537] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3][0m
[2mclient1 # [    0.143549] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mclient2 # [    0.003538] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b][0m
[2mclient2 # [    0.003539] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943][0m
[2mclient1 # [    0.144921] Calibrating delay loop (skipped) preset value.. 3599.17 BogoMIPS (lpj=1799585)[0m
[2mclient2 # [    0.003887] No NUMA configuration found[0m
[2mclient1 # [    0.145903] pid_max: default: 32768 minimum: 301[0m
[2mclient2 # [    0.003899] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff][0m
[2mclient1 # [    0.146972] LSM: Security Framework initializing[0m
[2mclient1 # [    0.147612] landlock: Up and running.[0m
[2mclient2 # [    0.003911] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff][0m
[2mclient2 # [    0.003999] Zone ranges:[0m
[2mclient1 # [    0.147903] Yama: becoming mindful.[0m
[2mclient1 # [    0.148272] SELinux:  Initializing.[0m
[2mclient2 # [    0.004002]   DMA      [mem 0x0000000000001000-0x0000000000ffffff][0m
[2mclient1 # [    0.148968] LSM support for eBPF active[0m
[2mclient2 # [    0.004005]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff][0m
[2mclient2 # [    0.004008]   Normal   empty[0m
[2mclient1 # [    0.149432] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.004009]   Device   empty[0m
[2mclient2 # [    0.004010] Movable zone start for each node[0m
[2mclient1 # [    0.149932] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.004010] Early memory node ranges[0m
[2mclient2 # [    0.004011]   node   0: [mem 0x0000000000001000-0x000000000009efff][0m
[2mclient2 # [    0.004015]   node   0: [mem 0x0000000000100000-0x000000003ffdafff][0m
[2mclient2 # [    0.004018] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff][0m
[2mclient1 # [    0.153421] x86/cpu: User Mode Instruction Prevention (UMIP) activated[0m
[2mclient2 # [    0.004523] On node 0, zone DMA: 1 pages in unavailable ranges[0m
[2mclient2 # [    0.004648] On node 0, zone DMA: 97 pages in unavailable ranges[0m
[2mclient1 # [    0.154099] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127[0m
[2mclient2 # [    0.017920] On node 0, zone DMA32: 37 pages in unavailable ranges[0m
[2mclient1 # [    0.154902] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0[0m
[2mclient2 # [    0.018370] ACPI: PM-Timer IO Port: 0x608[0m
[2mclient2 # [    0.018385] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])[0m
[2mclient1 # [    0.155956] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization[0m
[2mclient1 # [    0.156911] Spectre V2 : Mitigation: Retpolines[0m
[2mclient2 # [    0.018448] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23[0m
[2mclient1 # [    0.157350] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch[0m
[2mclient2 # [    0.018453] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)[0m
[2mclient1 # [    0.157903] Spectre V2 : Enabling Restricted Speculation for firmware calls[0m
[2mclient2 # [    0.018455] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)[0m
[2mclient2 # [    0.018459] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)[0m
[2mclient1 # [    0.158923] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier[0m
[2mclient2 # [    0.018462] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)[0m
[2mclient2 # [    0.018463] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)[0m
[2mclient1 # [    0.159902] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl and seccomp[0m
[2mclient2 # [    0.018465] ACPI: Using ACPI (MADT) for SMP configuration information[0m
[2mclient2 # [    0.018467] ACPI: HPET id: 0x8086a201 base: 0xfed00000[0m
[2mclient2 # [    0.018474] TSC deadline timer available[0m
[2mclient2 # [    0.018481] smpboot: Allowing 1 CPUs, 0 hotplug CPUs[0m
[2mclient2 # [    0.018566] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff][0m
[2mserver # Probing EDD (edd=off to disable)... oc[?7l[2J[0mk[    0.000000] Linux version 5.15.49 (nixbld@localhost) (gcc (GCC) 11.3.0, GNU ld (GNU Binutils) 2.38) #1-NixOS SMP Wed Jun 22 12:22:05 UTC 2022[0m
[2mclient2 # [    0.018569] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff][0m
[2mclient2 # [    0.018570] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff][0m
[2mclient2 # [    0.018571] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff][0m
[2mserver # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/fwbfwazqyvp302bp4bfm98akryph2zmf-nixos-system-server-22.11.git.efea022d6feM/init regInfo=/nix/store/2sfvja01zycvmhcv1bzw39xq99krx75b-closure-info/registration console=ttyS0[0m
[2mclient2 # [    0.018574] [mem 0x40000000-0xfeffbfff] available for PCI devices[0m
[2mclient2 # [    0.018576] Booting paravirtualized kernel on KVM[0m
[2mserver # [    0.000000] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'[0m
[2mserver # [    0.000000] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'[0m
[2mclient2 # [    0.018591] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns[0m
[2mserver # [    0.000000] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'[0m
[2mclient2 # [    0.021845] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1[0m
[2mclient1 # [    0.170338] Freeing SMP alternatives memory: 32K[0m
[2mserver # [    0.000000] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256[0m
[2mclient2 # [    0.023551] percpu: Embedded 55 pages/cpu s186584 r8192 d30504 u2097152[0m
[2mserver # [    0.000000] x86/fpu: Enabled xstate features 0x7, context size is 832 bytes, using 'compacted' format.[0m
[2mclient1 # [    0.171186] smpboot: CPU0: AMD Ryzen 7 5700U with Radeon Graphics (family: 0x17, model: 0x68, stepping: 0x1)[0m
[2mclient2 # [    0.023602] kvm-guest: setup async PF for cpu 0[0m
[2mserver # [    0.000000] signal: max sigframe size: 1776[0m
[2mclient2 # [    0.023605] kvm-guest: stealtime: cpu 0, msr 3e21c080[0m
[2mserver # [    0.000000] BIOS-provided physical RAM map:[0m
[2mclient1 # [    0.172222] Performance Events: Fam17h+ core perfctr, AMD PMU driver.[0m
[2mclient2 # [    0.023610] kvm-guest: PV spinlocks disabled, single CPU[0m
[2mclient1 # [    0.172903] ... version:                0[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009fbff] usable[0m
[2mclient1 # [    0.173301] ... bit width:              48[0m
[2mclient2 # [    0.023629] Built 1 zonelists, mobility grouping on.  Total pages: 257755[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x000000000009fc00-0x000000000009ffff] reserved[0m
[2mclient1 # [    0.173720] ... generic registers:      6[0m
[2mclient2 # [    0.023630] Policy zone: DMA32[0m
[2mclient1 # [    0.173901] ... value mask:             0000ffffffffffff[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x00000000000f0000-0x00000000000fffff] reserved[0m
[2mclient1 # [    0.174438] ... max period:             00007fffffffffff[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x0000000000100000-0x000000003ffdafff] usable[0m
[2mclient1 # [    0.174900] ... fixed-purpose events:   0[0m
[2mclient1 # [    0.175306] ... event mask:             000000000000003f[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x000000003ffdb000-0x000000003fffffff] reserved[0m
[2mclient2 # [    0.023632] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/xg763vmq9vhyghi9n6jdzmr2fy3px9h1-nixos-system-client2-22.11.git.efea022d6feM/init regInfo=/nix/store/z6r13jcn2zg1xky7m6xfik0p89a71kxq-closure-info/registration console=ttyS0[0m
[2mclient1 # [    0.175997] rcu: Hierarchical SRCU implementation.[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x00000000feffc000-0x00000000feffffff] reserved[0m
[2mclient2 # [    0.023744] clocksource: clock= boot option is deprecated - use clocksource=xyz[0m
[2mclient1 # [    0.177317] smp: Bringing up secondary CPUs ...[0m
[2mserver # [    0.000000] BIOS-e820: [mem 0x00000000fffc0000-0x00000000ffffffff] reserved[0m
[2mclient1 # [    0.177787] smp: Brought up 1 node, 1 CPU[0m
[2mserver # [    0.000000] NX (Execute Disable) protection: active[0m
[2mclient1 # [    0.177907] smpboot: Max logical packages: 1[0m
[2mserver # [    0.000000] SMBIOS 2.8 present.[0m
[2mclient2 # [    0.023778] Unknown kernel command line parameters "regInfo=/nix/store/z6r13jcn2zg1xky7m6xfik0p89a71kxq-closure-info/registration", will be passed to user space.[0m
[2mclient1 # [    0.178382] smpboot: Total of 1 processors activated (3599.17 BogoMIPS)[0m
[2mserver # [    0.000000] DMI: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.16.0-0-gd239552ce722-prebuilt.qemu.org 04/01/2014[0m
[2mclient2 # [    0.024281] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)[0m
[2mserver # [    0.000000] Hypervisor detected: KVM[0m
[2mclient2 # [    0.024340] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)[0m
[2mserver # [    0.000000] kvm-clock: Using msrs 4b564d01 and 4b564d00[0m
[2mclient2 # [    0.024409] mem auto-init: stack:off, heap alloc:off, heap free:off[0m
[2mserver # [    0.000000] kvm-clock: cpu 0, msr 1f993001, primary cpu clock[0m
[2mclient1 # [    0.181163] devtmpfs: initialized[0m
[2mserver # [    0.000003] kvm-clock: using sched offset of 354383217 cycles[0m
[2mclient1 # [    0.181688] x86/mm: Memory block size: 128MB[0m
[2mclient2 # [    0.027915] Memory: 985208K/1048036K available (12295K kernel code, 2278K rwdata, 7300K rodata, 1772K init, 2616K bss, 62568K reserved, 0K cma-reserved)[0m
[2mserver # [    0.000008] clocksource: kvm-clock: mask: 0xffffffffffffffff max_cycles: 0x1cd42e4dffb, max_idle_ns: 881590591483 ns[0m
[2mclient2 # [    0.027984] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1[0m
[2mclient1 # [    0.182278] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns[0m
[2mserver # [    0.000017] tsc: Detected 1799.585 MHz processor[0m
[2mclient2 # [    0.028006] ftrace: allocating 35154 entries in 138 pages[0m
[2mclient1 # [    0.182918] futex hash table entries: 256 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.000570] last_pfn = 0x3ffdb max_arch_pfn = 0x400000000[0m
[2mclient2 # [    0.040654] ftrace: allocated 138 pages with 3 groups[0m
[2mclient1 # [    0.183737] pinctrl core: initialized pinctrl subsystem[0m
[2mclient2 # [    0.041463] rcu: Hierarchical RCU implementation.[0m
[2mserver # [    0.000870] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- WT[0m
[2mclient2 # [    0.041467] rcu: 	RCU event tracing is enabled.[0m
[2mserver # [    0.002951] found SMP MP-table at [mem 0x000f5b50-0x000f5b5f][0m
[2mserver # [    0.003093] Using GB pages for direct mapping[0m
[2mclient2 # [    0.041470] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.[0m
[2mclient1 # [    0.184877] NET: Registered PF_NETLINK/PF_ROUTE protocol family[0m
[2mserver # [    0.003351] RAMDISK: [mem 0x3f52d000-0x3ffcffff][0m
[2mclient2 # [    0.041473] 	Trampoline variant of Tasks RCU enabled.[0m
[2mclient2 # [    0.041475] 	Rude variant of Tasks RCU enabled.[0m
[2mserver # [    0.003393] ACPI: Early table checksum verification disabled[0m
[2mclient1 # [    0.185851] audit: initializing netlink subsys (disabled)[0m
[2mclient2 # [    0.041476] 	Tracing variant of Tasks RCU enabled.[0m
[2mserver # [    0.003416] ACPI: RSDP 0x00000000000F5970 000014 (v00 BOCHS )[0m
[2mclient1 # [    0.186363] thermal_sys: Registered thermal governor 'bang_bang'[0m
[2mclient2 # [    0.041477] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.[0m
[2mserver # [    0.003426] ACPI: RSDT 0x000000003FFE1944 000034 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.186366] thermal_sys: Registered thermal governor 'step_wise'[0m
[2mclient2 # [    0.041478] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1[0m
[2mclient1 # [    0.186909] thermal_sys: Registered thermal governor 'user_space'[0m
[2mserver # [    0.003435] ACPI: FACP 0x000000003FFE17F8 000074 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient2 # [    0.046048] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16[0m
[2mclient1 # [    0.187550] cpuidle: using governor menu[0m
[2mclient2 # [    0.048208] random: crng init done[0m
[2mclient2 # [    0.051704] Console: colour VGA+ 80x25[0m
[2mserver # [    0.003441] ACPI: DSDT 0x000000003FFE0040 0017B8 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient2 # [    0.132846] printk: console [ttyS0] enabled[0m
[2mclient1 # [    0.188750] audit: type=2000 audit(1658335520.401:1): state=initialized audit_enabled=0 res=1[0m
[2mserver # [    0.003444] ACPI: FACS 0x000000003FFE0000 000040[0m
[2mclient2 # [    0.133403] ACPI: Core revision 20210730[0m
[2mclient1 # [    0.189169] ACPI: bus type PCI registered[0m
[2mserver # [    0.003446] ACPI: APIC 0x000000003FFE186C 000078 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.189597] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5[0m
[2mclient2 # [    0.134098] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns[0m
[2mserver # [    0.003450] ACPI: HPET 0x000000003FFE18E4 000038 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient1 # [    0.190133] PCI: Using configuration type 1 for base access[0m
[2mclient2 # [    0.135253] APIC: Switch to symmetric I/O mode setup[0m
[2mclient1 # [    0.190673] PCI: Using configuration type 1 for extended access[0m
[2mclient2 # [    0.136032] x2apic enabled[0m
[2mserver # [    0.003452] ACPI: WAET 0x000000003FFE191C 000028 (v01 BOCHS  BXPC     00000001 BXPC 00000001)[0m
[2mclient2 # [    0.136523] Switched APIC routing to physical x2apic.[0m
[2mserver # [    0.003454] ACPI: Reserving FACP table memory at [mem 0x3ffe17f8-0x3ffe186b][0m
[2mclient1 # [    0.191680] Kprobes globally optimized[0m
[2mserver # [    0.003456] ACPI: Reserving DSDT table memory at [mem 0x3ffe0040-0x3ffe17f7][0m
[2mclient1 # [    0.192177] HugeTLB registered 1.00 GiB page size, pre-allocated 0 pages[0m
[2mclient2 # [    0.137783] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1[0m
[2mserver # [    0.003457] ACPI: Reserving FACS table memory at [mem 0x3ffe0000-0x3ffe003f][0m
[2mclient1 # [    0.192809] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages[0m
[2mclient2 # [    0.138505] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mserver # [    0.003458] ACPI: Reserving APIC table memory at [mem 0x3ffe186c-0x3ffe18e3][0m
[2mclient1 # [    0.193503] ACPI: Added _OSI(Module Device)[0m
[2mserver # [    0.003459] ACPI: Reserving HPET table memory at [mem 0x3ffe18e4-0x3ffe191b][0m
[2mclient1 # [    0.193916] ACPI: Added _OSI(Processor Device)[0m
[2mclient2 # [    0.139711] Calibrating delay loop (skipped) preset value.. 3599.17 BogoMIPS (lpj=1799585)[0m
[2mclient1 # [    0.194330] ACPI: Added _OSI(3.0 _SCP Extensions)[0m
[2mclient2 # [    0.140695] pid_max: default: 32768 minimum: 301[0m
[2mserver # [    0.003459] ACPI: Reserving WAET table memory at [mem 0x3ffe191c-0x3ffe1943][0m
[2mclient1 # [    0.194771] ACPI: Added _OSI(Processor Aggregator Device)[0m
[2mserver # [    0.003768] No NUMA configuration found[0m
[2mclient2 # [    0.141247] LSM: Security Framework initializing[0m
[2mclient1 # [    0.194902] ACPI: Added _OSI(Linux-Dell-Video)[0m
[2mclient2 # [    0.141735] landlock: Up and running.[0m
[2mclient1 # [    0.195338] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)[0m
[2mserver # [    0.003773] Faking a node at [mem 0x0000000000000000-0x000000003ffdafff][0m
[2mclient2 # [    0.142686] Yama: becoming mindful.[0m
[2mclient1 # [    0.195843] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)[0m
[2mclient2 # [    0.143133] SELinux:  Initializing.[0m
[2mserver # [    0.003783] NODE_DATA(0) allocated [mem 0x3ffd6000-0x3ffdafff][0m
[2mserver # [    0.003866] Zone ranges:[0m
[2mclient2 # [    0.143554] LSM support for eBPF active[0m
[2mclient1 # [    0.196356] ACPI: 1 ACPI AML tables successfully acquired and loaded[0m
[2mserver # [    0.003869]   DMA      [mem 0x0000000000001000-0x0000000000ffffff][0m
[2mclient2 # [    0.143837] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.003872]   DMA32    [mem 0x0000000001000000-0x000000003ffdafff][0m
[2mserver # [    0.003874]   Normal   empty[0m
[2mclient1 # [    0.197877] ACPI: Interpreter enabled[0m
[2mserver # [    0.003875]   Device   empty[0m
[2mclient2 # [    0.144731] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient1 # [    0.197972] ACPI: PM: (supports S0 S3 S4 S5)[0m
[2mserver # [    0.003876] Movable zone start for each node[0m
[2mclient1 # [    0.198412] ACPI: Using IOAPIC for interrupt routing[0m
[2mserver # [    0.003877] Early memory node ranges[0m
[2mserver # [    0.003878]   node   0: [mem 0x0000000000001000-0x000000000009efff][0m
[2mclient1 # [    0.198973] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug[0m
[2mserver # [    0.003881]   node   0: [mem 0x0000000000100000-0x000000003ffdafff][0m
[2mclient2 # [    0.147304] x86/cpu: User Mode Instruction Prevention (UMIP) activated[0m
[2mclient1 # [    0.200030] ACPI: Enabled 2 GPEs in block 00 to 0F[0m
[2mserver # [    0.003884] Initmem setup node 0 [mem 0x0000000000001000-0x000000003ffdafff][0m
[2mclient2 # [    0.148804] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127[0m
[2mserver # [    0.004508] On node 0, zone DMA: 1 pages in unavailable ranges[0m
[2mclient2 # [    0.149463] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0[0m
[2mserver # [    0.004651] On node 0, zone DMA: 97 pages in unavailable ranges[0m
[2mclient1 # [    0.201904] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])[0m
[2mclient2 # [    0.149739] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization[0m
[2mserver # [    0.016414] On node 0, zone DMA32: 37 pages in unavailable ranges[0m
[2mclient1 # [    0.202556] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3][0m
[2mserver # [    0.016879] ACPI: PM-Timer IO Port: 0x608[0m
[2mclient2 # [    0.150697] Spectre V2 : Mitigation: Retpolines[0m
[2mclient1 # [    0.203049] acpiphp: Slot [3] registered[0m
[2mserver # [    0.016895] ACPI: LAPIC_NMI (acpi_id[0xff] dfl dfl lint[0x1])[0m
[2mclient1 # [    0.203467] acpiphp: Slot [4] registered[0m
[2mclient2 # [    0.151685] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch[0m
[2mclient1 # [    0.203878] acpiphp: Slot [5] registered[0m
[2mserver # [    0.016948] IOAPIC[0]: apic_id 0, version 17, address 0xfec00000, GSI 0-23[0m
[2mclient1 # [    0.203917] acpiphp: Slot [6] registered[0m
[2mclient2 # [    0.152689] Spectre V2 : Enabling Restricted Speculation for firmware calls[0m
[2mclient1 # [    0.204322] acpiphp: Slot [7] registered[0m
[2mserver # [    0.016953] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)[0m
[2mclient1 # [    0.204725] acpiphp: Slot [8] registered[0m
[2mclient2 # [    0.153425] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier[0m
[2mclient1 # [    0.204931] acpiphp: Slot [9] registered[0m
[2mserver # [    0.016955] ACPI: INT_SRC_OVR (bus 0 bus_irq 5 global_irq 5 high level)[0m
[2mclient1 # [    0.205326] acpiphp: Slot [10] registered[0m
[2mclient1 # [    0.205753] acpiphp: Slot [11] registered[0m
[2mclient2 # [    0.153692] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl and seccomp[0m
[2mserver # [    0.016959] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 high level)[0m
[2mclient1 # [    0.205935] acpiphp: Slot [12] registered[0m
[2mserver # [    0.016964] ACPI: INT_SRC_OVR (bus 0 bus_irq 10 global_irq 10 high level)[0m
[2mclient1 # [    0.206362] acpiphp: Slot [13] registered[0m
[2mclient1 # [    0.206787] acpiphp: Slot [14] registered[0m
[2mserver # [    0.016965] ACPI: INT_SRC_OVR (bus 0 bus_irq 11 global_irq 11 high level)[0m
[2mclient1 # [    0.206917] acpiphp: Slot [15] registered[0m
[2mclient1 # [    0.207364] acpiphp: Slot [16] registered[0m
[2mserver # [    0.016967] ACPI: Using ACPI (MADT) for SMP configuration information[0m
[2mclient1 # [    0.207768] acpiphp: Slot [17] registered[0m
[2mserver # [    0.016968] ACPI: HPET id: 0x8086a201 base: 0xfed00000[0m
[2mclient1 # [    0.207937] acpiphp: Slot [18] registered[0m
[2mserver # [    0.016978] TSC deadline timer available[0m
[2mclient1 # [    0.208364] acpiphp: Slot [19] registered[0m
[2mclient1 # [    0.208776] acpiphp: Slot [20] registered[0m
[2mserver # [    0.016988] smpboot: Allowing 1 CPUs, 0 hotplug CPUs[0m
[2mclient1 # [    0.208922] acpiphp: Slot [21] registered[0m
[2mclient1 # [    0.209328] acpiphp: Slot [22] registered[0m
[2mserver # [    0.017086] PM: hibernation: Registered nosave memory: [mem 0x00000000-0x00000fff][0m
[2mclient1 # [    0.209773] acpiphp: Slot [23] registered[0m
[2mclient1 # [    0.209920] acpiphp: Slot [24] registered[0m
[2mserver # [    0.017089] PM: hibernation: Registered nosave memory: [mem 0x0009f000-0x0009ffff][0m
[2mclient1 # [    0.210336] acpiphp: Slot [25] registered[0m
[2mclient1 # [    0.210753] acpiphp: Slot [26] registered[0m
[2mserver # [    0.017090] PM: hibernation: Registered nosave memory: [mem 0x000a0000-0x000effff][0m
[2mclient1 # [    0.210916] acpiphp: Slot [27] registered[0m
[2mclient1 # [    0.211362] acpiphp: Slot [28] registered[0m
[2mserver # [    0.017091] PM: hibernation: Registered nosave memory: [mem 0x000f0000-0x000fffff][0m
[2mclient1 # [    0.211785] acpiphp: Slot [29] registered[0m
[2mclient1 # [    0.211936] acpiphp: Slot [30] registered[0m
[2mserver # [    0.017095] [mem 0x40000000-0xfeffbfff] available for PCI devices[0m
[2mclient1 # [    0.212356] acpiphp: Slot [31] registered[0m
[2mserver # [    0.017098] Booting paravirtualized kernel on KVM[0m
[2mclient2 # [    0.163953] Freeing SMP alternatives memory: 32K[0m
[2mclient1 # [    0.212800] PCI host bridge to bus 0000:00[0m
[2mclient1 # [    0.212905] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window][0m
[2mserver # [    0.017117] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1910969940391419 ns[0m
[2mclient2 # [    0.164879] smpboot: CPU0: AMD Ryzen 7 5700U with Radeon Graphics (family: 0x17, model: 0x68, stepping: 0x1)[0m
[2mclient1 # [    0.213572] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window][0m
[2mserver # [    0.020382] setup_percpu: NR_CPUS:384 nr_cpumask_bits:384 nr_cpu_ids:1 nr_node_ids:1[0m
[2mclient1 # [    0.213900] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window][0m
[2mclient2 # [    0.166051] Performance Events: Fam17h+ core perfctr, AMD PMU driver.[0m
[2mserver # [    0.022299] percpu: Embedded 55 pages/cpu s186584 r8192 d30504 u2097152[0m
[2mclient2 # [    0.166695] ... version:                0[0m
[2mclient1 # [    0.214627] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    0.022357] kvm-guest: setup async PF for cpu 0[0m
[2mclient2 # [    0.167127] ... bit width:              48[0m
[2mclient1 # [    0.214901] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window][0m
[2mclient2 # [    0.167566] ... generic registers:      6[0m
[2mserver # [    0.022361] kvm-guest: stealtime: cpu 0, msr 3e21c080[0m
[2mclient1 # [    0.215634] pci_bus 0000:00: root bus resource [bus 00-ff][0m
[2mclient2 # [    0.167695] ... value mask:             0000ffffffffffff[0m
[2mserver # [    0.022367] kvm-guest: PV spinlocks disabled, single CPU[0m
[2mclient2 # [    0.168292] ... max period:             00007fffffffffff[0m
[2mclient1 # [    0.216094] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000[0m
[2mserver # [    0.022397] Built 1 zonelists, mobility grouping on.  Total pages: 257755[0m
[2mclient2 # [    0.168695] ... fixed-purpose events:   0[0m
[2mserver # [    0.022398] Policy zone: DMA32[0m
[2mclient2 # [    0.169131] ... event mask:             000000000000003f[0m
[2mclient1 # [    0.217325] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100[0m
[2mclient2 # [    0.169892] rcu: Hierarchical SRCU implementation.[0m
[2mclient1 # [    0.218415] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180[0m
[2mclient2 # [    0.171126] smp: Bringing up secondary CPUs ...[0m
[2mclient2 # [    0.171650] smp: Brought up 1 node, 1 CPU[0m
[2mserver # [    0.022401] Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/fwbfwazqyvp302bp4bfm98akryph2zmf-nixos-system-server-22.11.git.efea022d6feM/init regInfo=/nix/store/2sfvja01zycvmhcv1bzw39xq99krx75b-closure-info/registration console=ttyS0[0m
[2mclient2 # [    0.171696] smpboot: Max logical packages: 1[0m
[2mserver # [    0.022485] clocksource: clock= boot option is deprecated - use clocksource=xyz[0m
[2mclient2 # [    0.172190] smpboot: Total of 1 processors activated (3599.17 BogoMIPS)[0m
[2mclient1 # [    0.220914] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef][0m
[2mserver # [    0.022513] Unknown kernel command line parameters "regInfo=/nix/store/2sfvja01zycvmhcv1bzw39xq99krx75b-closure-info/registration", will be passed to user space.[0m
[2mserver # [    0.023032] Dentry cache hash table entries: 131072 (order: 8, 1048576 bytes, linear)[0m
[2mclient1 # [    0.222929] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7][0m
[2mserver # [    0.023167] Inode-cache hash table entries: 65536 (order: 7, 524288 bytes, linear)[0m
[2mclient2 # [    0.175226] devtmpfs: initialized[0m
[2mclient1 # [    0.223671] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6][0m
[2mserver # [    0.023251] mem auto-init: stack:off, heap alloc:off, heap free:off[0m
[2mclient2 # [    0.175863] x86/mm: Memory block size: 128MB[0m
[2mclient1 # [    0.223902] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177][0m
[2mclient1 # [    0.224597] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376][0m
[2mserver # [    0.026372] Memory: 985208K/1048036K available (12295K kernel code, 2278K rwdata, 7300K rodata, 1772K init, 2616K bss, 62568K reserved, 0K cma-reserved)[0m
[2mclient2 # [    0.176735] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns[0m
[2mclient1 # [    0.225126] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300[0m
[2mserver # [    0.026439] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=1, Nodes=1[0m
[2mclient2 # [    0.177708] futex hash table entries: 256 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.026461] ftrace: allocating 35154 entries in 138 pages[0m
[2mclient2 # [    0.178654] pinctrl core: initialized pinctrl subsystem[0m
[2mserver # [    0.039186] ftrace: allocated 138 pages with 3 groups[0m
[2mserver # [    0.039984] rcu: Hierarchical RCU implementation.[0m
[2mclient1 # [    0.227359] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f][0m
[2mserver # [    0.039990] rcu: 	RCU event tracing is enabled.[0m
[2mserver # [    0.039995] rcu: 	RCU restricting CPUs from NR_CPUS=384 to nr_cpu_ids=1.[0m
[2mclient2 # [    0.179909] NET: Registered PF_NETLINK/PF_ROUTE protocol family[0m
[2mserver # [    0.039998] 	Trampoline variant of Tasks RCU enabled.[0m
[2mserver # [    0.040000] 	Rude variant of Tasks RCU enabled.[0m
[2mclient1 # [    0.229085] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000[0m
[2mclient2 # [    0.181035] audit: initializing netlink subsys (disabled)[0m
[2mserver # [    0.040000] 	Tracing variant of Tasks RCU enabled.[0m
[2mclient1 # [    0.230065] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI[0m
[2mserver # [    0.040002] rcu: RCU calculated value of scheduler-enlistment delay is 100 jiffies.[0m
[2mclient2 # [    0.182161] thermal_sys: Registered thermal governor 'bang_bang'[0m
[2mclient1 # [    0.230813] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB[0m
[2mserver # [    0.040002] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=1[0m
[2mclient2 # [    0.182164] thermal_sys: Registered thermal governor 'step_wise'[0m
[2mserver # [    0.043464] NR_IRQS: 24832, nr_irqs: 256, preallocated irqs: 16[0m
[2mclient2 # [    0.182701] thermal_sys: Registered thermal governor 'user_space'[0m
[2mserver # [    0.045305] random: crng init done[0m
[2mclient2 # [    0.183359] cpuidle: using governor menu[0m
[2mclient1 # [    0.231889] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000[0m
[2mserver # [    0.049213] Console: colour VGA+ 80x25[0m
[2mserver # [    0.131751] printk: console [ttyS0] enabled[0m
[2mclient2 # [    0.184608] audit: type=2000 audit(1658335520.457:1): state=initialized audit_enabled=0 res=1[0m
[2mserver # [    0.132386] ACPI: Core revision 20210730[0m
[2mclient2 # [    0.184894] ACPI: bus type PCI registered[0m
[2mclient1 # [    0.232948] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref][0m
[2mclient2 # [    0.185416] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5[0m
[2mserver # [    0.133220] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 19112604467 ns[0m
[2mserver # [    0.134500] APIC: Switch to symmetric I/O mode setup[0m
[2mclient2 # [    0.185941] PCI: Using configuration type 1 for base access[0m
[2mserver # [    0.135191] x2apic enabled[0m
[2mclient2 # [    0.186535] PCI: Using configuration type 1 for extended access[0m
[2mclient1 # [    0.234948] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff][0m
[2mserver # [    0.135775] Switched APIC routing to physical x2apic.[0m
[2mclient2 # [    0.187512] Kprobes globally optimized[0m
[2mserver # [    0.137176] ..TIMER: vector=0x30 apic1=0 pin1=2 apic2=-1 pin2=-1[0m
[2mclient2 # [    0.187959] HugeTLB registered 1.00 GiB page size, pre-allocated 0 pages[0m
[2mclient2 # [    0.188703] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages[0m
[2mserver # [    0.137905] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mserver # [    0.139271] Calibrating delay loop (skipped) preset value.. 3599.17 BogoMIPS (lpj=1799585)[0m
[2mclient2 # [    0.190195] ACPI: Added _OSI(Module Device)[0m
[2mclient2 # [    0.190666] ACPI: Added _OSI(Processor Device)[0m
[2mserver # [    0.140259] pid_max: default: 32768 minimum: 301[0m
[2mclient2 # [    0.190707] ACPI: Added _OSI(3.0 _SCP Extensions)[0m
[2mserver # [    0.141346] LSM: Security Framework initializing[0m
[2mclient2 # [    0.191208] ACPI: Added _OSI(Processor Aggregator Device)[0m
[2mserver # [    0.142343] landlock: Up and running.[0m
[2mclient2 # [    0.191701] ACPI: Added _OSI(Linux-Dell-Video)[0m
[2mserver # [    0.142817] Yama: becoming mindful.[0m
[2mclient1 # [    0.239946] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref][0m
[2mclient2 # [    0.192220] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)[0m
[2mserver # [    0.143281] SELinux:  Initializing.[0m
[2mserver # [    0.143701] LSM support for eBPF active[0m
[2mclient2 # [    0.192712] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)[0m
[2mclient1 # [    0.240814] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff][0m
[2mserver # [    0.144339] Mount-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.193758] ACPI: 1 ACPI AML tables successfully acquired and loaded[0m
[2mclient1 # [    0.241726] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000[0m
[2mserver # [    0.145266] Mountpoint-cache hash table entries: 2048 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.196017] ACPI: Interpreter enabled[0m
[2mclient1 # [    0.242908] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f][0m
[2mclient2 # [    0.196703] ACPI: PM: (supports S0 S3 S4 S5)[0m
[2mserver # [    0.147816] x86/cpu: User Mode Instruction Prevention (UMIP) activated[0m
[2mclient2 # [    0.197166] ACPI: Using IOAPIC for interrupt routing[0m
[2mclient1 # [    0.244393] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff][0m
[2mserver # [    0.148554] Last level iTLB entries: 4KB 512, 2MB 255, 4MB 127[0m
[2mclient2 # [    0.197748] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug[0m
[2mserver # [    0.149249] Last level dTLB entries: 4KB 512, 2MB 255, 4MB 127, 1GB 0[0m
[2mclient2 # [    0.198816] ACPI: Enabled 2 GPEs in block 00 to 0F[0m
[2mserver # [    0.150290] Spectre V1 : Mitigation: usercopy/swapgs barriers and __user pointer sanitization[0m
[2mserver # [    0.151254] Spectre V2 : Mitigation: Retpolines[0m
[2mserver # [    0.151733] Spectre V2 : Spectre v2 / SpectreRSB mitigation: Filling RSB on context switch[0m
[2mclient2 # [    0.200872] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])[0m
[2mserver # [    0.152248] Spectre V2 : Enabling Restricted Speculation for firmware calls[0m
[2mclient2 # [    0.201722] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3][0m
[2mserver # [    0.153260] Spectre V2 : mitigation: Enabling conditional Indirect Branch Prediction Barrier[0m
[2mclient2 # [    0.202863] acpiphp: Slot [3] registered[0m
[2mserver # [    0.154247] Speculative Store Bypass: Mitigation: Speculative Store Bypass disabled via prctl and seccomp[0m
[2mclient2 # [    0.203357] acpiphp: Slot [4] registered[0m
[2mclient2 # [    0.203776] acpiphp: Slot [5] registered[0m
[2mclient1 # [    0.247642] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref][0m
[2mclient2 # [    0.204273] acpiphp: Slot [6] registered[0m
[2mclient2 # [    0.204711] acpiphp: Slot [7] registered[0m
[2mclient2 # [    0.205222] acpiphp: Slot [8] registered[0m
[2mclient1 # [    0.248818] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref][0m
[2mclient2 # [    0.205713] acpiphp: Slot [9] registered[0m
[2mclient2 # [    0.206179] acpiphp: Slot [10] registered[0m
[2mclient2 # [    0.206628] acpiphp: Slot [11] registered[0m
[2mclient1 # [    0.249711] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mclient2 # [    0.206752] acpiphp: Slot [12] registered[0m
[2mclient2 # [    0.207242] acpiphp: Slot [13] registered[0m
[2mclient2 # [    0.207739] acpiphp: Slot [14] registered[0m
[2mclient1 # [    0.250640] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f][0m
[2mclient2 # [    0.208233] acpiphp: Slot [15] registered[0m
[2mclient2 # [    0.208768] acpiphp: Slot [16] registered[0m
[2mclient2 # [    0.209228] acpiphp: Slot [17] registered[0m
[2mclient2 # [    0.209699] acpiphp: Slot [18] registered[0m
[2mclient2 # [    0.210168] acpiphp: Slot [19] registered[0m
[2mclient2 # [    0.210725] acpiphp: Slot [20] registered[0m
[2mclient1 # [    0.252906] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref][0m
[2mclient2 # [    0.211209] acpiphp: Slot [21] registered[0m
[2mclient2 # [    0.211707] acpiphp: Slot [22] registered[0m
[2mserver # [    0.164120] Freeing SMP alternatives memory: 32K[0m
[2mclient2 # [    0.212177] acpiphp: Slot [23] registered[0m
[2mclient2 # [    0.212710] acpiphp: Slot [24] registered[0m
[2mclient2 # [    0.213159] acpiphp: Slot [25] registered[0m
[2mserver # [    0.164626] smpboot: CPU0: AMD Ryzen 7 5700U with Radeon Graphics (family: 0x17, model: 0x68, stepping: 0x1)[0m
[2mclient2 # [    0.213693] acpiphp: Slot [26] registered[0m
[2mclient2 # [    0.214197] acpiphp: Slot [27] registered[0m
[2mserver # [    0.165565] Performance Events: Fam17h+ core perfctr, AMD PMU driver.[0m
[2mclient2 # [    0.214709] acpiphp: Slot [28] registered[0m
[2mserver # [    0.166264] ... version:                0[0m
[2mserver # [    0.166673] ... bit width:              48[0m
[2mclient2 # [    0.215190] acpiphp: Slot [29] registered[0m
[2mclient1 # [    0.254993] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200[0m
[2mserver # [    0.167089] ... generic registers:      6[0m
[2mclient2 # [    0.215702] acpiphp: Slot [30] registered[0m
[2mserver # [    0.167250] ... value mask:             0000ffffffffffff[0m
[2mclient2 # [    0.216192] acpiphp: Slot [31] registered[0m
[2mserver # [    0.167791] ... max period:             00007fffffffffff[0m
[2mclient2 # [    0.216684] PCI host bridge to bus 0000:00[0m
[2mserver # [    0.168247] ... fixed-purpose events:   0[0m
[2mclient1 # [    0.256905] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf][0m
[2mclient2 # [    0.217131] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window][0m
[2mserver # [    0.168671] ... event mask:             000000000000003f[0m
[2mclient2 # [    0.217699] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window][0m
[2mserver # [    0.169396] rcu: Hierarchical SRCU implementation.[0m
[2mclient1 # [    0.258408] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff][0m
[2mclient2 # [    0.218519] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    0.170595] smp: Bringing up secondary CPUs ...[0m
[2mserver # [    0.171099] smp: Brought up 1 node, 1 CPU[0m
[2mclient2 # [    0.218700] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    0.171258] smpboot: Max logical packages: 1[0m
[2mclient2 # [    0.219699] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window][0m
[2mserver # [    0.171691] smpboot: Total of 1 processors activated (3599.17 BogoMIPS)[0m
[2mclient2 # [    0.220566] pci_bus 0000:00: root bus resource [bus 00-ff][0m
[2mclient1 # [    0.260907] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref][0m
[2mclient2 # [    0.220939] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000[0m
[2mclient2 # [    0.222422] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100[0m
[2mserver # [    0.174658] devtmpfs: initialized[0m
[2mserver # [    0.175469] x86/mm: Memory block size: 128MB[0m
[2mclient2 # [    0.223414] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180[0m
[2mserver # [    0.176665] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns[0m
[2mclient1 # [    0.263229] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200[0m
[2mserver # [    0.177284] futex hash table entries: 256 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.178312] pinctrl core: initialized pinctrl subsystem[0m
[2mclient1 # [    0.265896] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f][0m
[2mclient2 # [    0.227036] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef][0m
[2mserver # [    0.180346] NET: Registered PF_NETLINK/PF_ROUTE protocol family[0m
[2mserver # [    0.181383] audit: initializing netlink subsys (disabled)[0m
[2mclient2 # [    0.228515] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7][0m
[2mclient1 # [    0.266913] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff][0m
[2mclient2 # [    0.228696] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6][0m
[2mserver # [    0.182479] thermal_sys: Registered thermal governor 'bang_bang'[0m
[2mclient2 # [    0.229348] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177][0m
[2mserver # [    0.182483] thermal_sys: Registered thermal governor 'step_wise'[0m
[2mserver # [    0.183156] thermal_sys: Registered thermal governor 'user_space'[0m
[2mserver # [    0.183285] cpuidle: using governor menu[0m
[2mclient2 # [    0.229699] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376][0m
[2mclient2 # [    0.230904] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300[0m
[2mserver # [    0.184763] audit: type=2000 audit(1658335520.509:1): state=initialized audit_enabled=0 res=1[0m
[2mclient1 # [    0.270396] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref][0m
[2mserver # [    0.185445] ACPI: bus type PCI registered[0m
[2mserver # [    0.185901] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5[0m
[2mserver # [    0.186626] PCI: Using configuration type 1 for base access[0m
[2mclient2 # [    0.233447] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f][0m
[2mserver # [    0.187193] PCI: Using configuration type 1 for extended access[0m
[2mserver # [    0.187996] Kprobes globally optimized[0m
[2mclient2 # [    0.234902] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000[0m
[2mserver # [    0.188493] HugeTLB registered 1.00 GiB page size, pre-allocated 0 pages[0m
[2mclient1 # [    0.273733] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient2 # [    0.235911] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI[0m
[2mserver # [    0.189213] HugeTLB registered 2.00 MiB page size, pre-allocated 0 pages[0m
[2mclient2 # [    0.236674] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB[0m
[2mserver # [    0.189899] ACPI: Added _OSI(Module Device)[0m
[2mclient1 # [    0.274910] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f][0m
[2mserver # [    0.190264] ACPI: Added _OSI(Processor Device)[0m
[2mclient2 # [    0.237130] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000[0m
[2mserver # [    0.190721] ACPI: Added _OSI(3.0 _SCP Extensions)[0m
[2mserver # [    0.191205] ACPI: Added _OSI(Processor Aggregator Device)[0m
[2mclient1 # [    0.276271] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff][0m
[2mserver # [    0.191270] ACPI: Added _OSI(Linux-Dell-Video)[0m
[2mserver # [    0.191777] ACPI: Added _OSI(Linux-Lenovo-NV-HDMI-Audio)[0m
[2mserver # [    0.192272] ACPI: Added _OSI(Linux-HPI-Hybrid-Graphics)[0m
[2mclient2 # [    0.239729] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref][0m
[2mserver # [    0.193436] ACPI: 1 ACPI AML tables successfully acquired and loaded[0m
[2mserver # [    0.195218] ACPI: Interpreter enabled[0m
[2mserver # [    0.195279] ACPI: PM: (supports S0 S3 S4 S5)[0m
[2mserver # [    0.195740] ACPI: Using IOAPIC for interrupt routing[0m
[2mclient2 # [    0.242391] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff][0m
[2mclient1 # [    0.279342] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref][0m
[2mserver # [    0.196282] PCI: Using host bridge windows from ACPI; if necessary, use "pci=nocrs" and report a bug[0m
[2mserver # [    0.197333] ACPI: Enabled 2 GPEs in block 00 to 0F[0m
[2mclient1 # [    0.281795] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000[0m
[2mserver # [    0.199270] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])[0m
[2mserver # [    0.199933] acpi PNP0A03:00: _OSC: OS supports [ExtendedConfig ASPM ClockPM Segments MSI HPX-Type3][0m
[2mclient1 # [    0.282887] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f][0m
[2mserver # [    0.200399] acpiphp: Slot [3] registered[0m
[2mserver # [    0.200856] acpiphp: Slot [4] registered[0m
[2mserver # [    0.201321] acpiphp: Slot [5] registered[0m
[2mclient1 # [    0.283799] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff][0m
[2mserver # [    0.201895] acpiphp: Slot [6] registered[0m
[2mserver # [    0.202300] acpiphp: Slot [7] registered[0m
[2mserver # [    0.202777] acpiphp: Slot [8] registered[0m
[2mserver # [    0.203193] acpiphp: Slot [9] registered[0m
[2mclient2 # [    0.247371] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref][0m
[2mserver # [    0.203270] acpiphp: Slot [10] registered[0m
[2mserver # [    0.203694] acpiphp: Slot [11] registered[0m
[2mserver # [    0.204146] acpiphp: Slot [12] registered[0m
[2mclient2 # [    0.247834] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff][0m
[2mserver # [    0.204277] acpiphp: Slot [13] registered[0m
[2mclient1 # [    0.286501] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref][0m
[2mserver # [    0.204706] acpiphp: Slot [14] registered[0m
[2mserver # [    0.205157] acpiphp: Slot [15] registered[0m
[2mclient2 # [    0.249535] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000[0m
[2mserver # [    0.205282] acpiphp: Slot [16] registered[0m
[2mserver # [    0.205743] acpiphp: Slot [17] registered[0m
[2mserver # [    0.206165] acpiphp: Slot [18] registered[0m
[2mserver # [    0.206318] acpiphp: Slot [19] registered[0m
[2mserver # [    0.206746] acpiphp: Slot [20] registered[0m
[2mclient2 # [    0.250695] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f][0m
[2mserver # [    0.207187] acpiphp: Slot [21] registered[0m
[2mserver # [    0.207270] acpiphp: Slot [22] registered[0m
[2mserver # [    0.207699] acpiphp: Slot [23] registered[0m
[2mserver # [    0.208137] acpiphp: Slot [24] registered[0m
[2mclient2 # [    0.252303] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff][0m
[2mserver # [    0.208269] acpiphp: Slot [25] registered[0m
[2mclient1 # [    0.290071] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000[0m
[2mserver # [    0.208711] acpiphp: Slot [26] registered[0m
[2mserver # [    0.209131] acpiphp: Slot [27] registered[0m
[2mserver # [    0.209322] acpiphp: Slot [28] registered[0m
[2mserver # [    0.209732] acpiphp: Slot [29] registered[0m
[2mclient1 # [    0.291587] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf][0m
[2mserver # [    0.210283] acpiphp: Slot [30] registered[0m
[2mserver # [    0.210734] acpiphp: Slot [31] registered[0m
[2mclient1 # [    0.292644] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff][0m
[2mserver # [    0.211310] PCI host bridge to bus 0000:00[0m
[2mserver # [    0.211821] pci_bus 0000:00: root bus resource [io  0x0000-0x0cf7 window][0m
[2mserver # [    0.212260] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff window][0m
[2mserver # [    0.213049] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    0.213261] pci_bus 0000:00: root bus resource [mem 0x40000000-0xfebfffff window][0m
[2mclient1 # [    0.294928] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref][0m
[2mclient2 # [    0.256695] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref][0m
[2mserver # [    0.214005] pci_bus 0000:00: root bus resource [mem 0x100000000-0x17fffffff window][0m
[2mserver # [    0.214253] pci_bus 0000:00: root bus resource [bus 00-ff][0m
[2mclient2 # [    0.258398] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref][0m
[2mserver # [    0.215036] pci 0000:00:00.0: [8086:1237] type 00 class 0x060000[0m
[2mserver # [    0.215930] pci 0000:00:01.0: [8086:7000] type 00 class 0x060100[0m
[2mclient1 # [    0.297482] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref][0m
[2mclient2 # [    0.260153] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mserver # [    0.216801] pci 0000:00:01.1: [8086:7010] type 00 class 0x010180[0m
[2mclient2 # [    0.261465] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f][0m
[2mclient1 # [    0.298959] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000[0m
[2mserver # [    0.219300] pci 0000:00:01.1: reg 0x20: [io  0xc1e0-0xc1ef][0m
[2mclient1 # [    0.300726] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff][0m
[2mserver # [    0.221284] pci 0000:00:01.1: legacy IDE quirk: reg 0x10: [io  0x01f0-0x01f7][0m
[2mclient1 # [    0.302765] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref][0m
[2mserver # [    0.222205] pci 0000:00:01.1: legacy IDE quirk: reg 0x14: [io  0x03f6][0m
[2mclient2 # [    0.264417] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref][0m
[2mserver # [    0.222258] pci 0000:00:01.1: legacy IDE quirk: reg 0x18: [io  0x0170-0x0177][0m
[2mserver # [    0.222994] pci 0000:00:01.1: legacy IDE quirk: reg 0x1c: [io  0x0376][0m
[2mserver # [    0.223467] pci 0000:00:01.2: [8086:7020] type 00 class 0x0c0300[0m
[2mclient2 # [    0.266297] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient1 # [    0.304991] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000[0m
[2mclient2 # [    0.267528] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf][0m
[2mclient1 # [    0.306811] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff][0m
[2mclient2 # [    0.268694] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff][0m
[2mserver # [    0.226281] pci 0000:00:01.2: reg 0x20: [io  0xc100-0xc11f][0m
[2mclient1 # [    0.307909] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff][0m
[2mserver # [    0.228385] pci 0000:00:01.3: [8086:7113] type 00 class 0x068000[0m
[2mserver # [    0.229624] pci 0000:00:01.3: quirk: [io  0x0600-0x063f] claimed by PIIX4 ACPI[0m
[2mserver # [    0.230298] pci 0000:00:01.3: quirk: [io  0x0700-0x070f] claimed by PIIX4 SMB[0m
[2mclient1 # [    0.311385] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref][0m
[2mserver # [    0.231508] pci 0000:00:02.0: [1234:1111] type 00 class 0x030000[0m
[2mclient2 # [    0.273187] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref][0m
[2mserver # [    0.233658] pci 0000:00:02.0: reg 0x10: [mem 0xfd000000-0xfdffffff pref][0m
[2mclient2 # [    0.276896] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient1 # [    0.315457] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mclient2 # [    0.278060] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f][0m
[2mserver # [    0.237296] pci 0000:00:02.0: reg 0x18: [mem 0xfebd0000-0xfebd0fff][0m
[2mclient1 # [    0.316757] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df][0m
[2mclient2 # [    0.279694] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff][0m
[2mclient1 # [    0.319246] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref][0m
[2mserver # [    0.241762] pci 0000:00:02.0: reg 0x30: [mem 0xfebc0000-0xfebcffff pref][0m
[2mclient2 # [    0.283654] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref][0m
[2mserver # [    0.242433] pci 0000:00:02.0: Video device with shadowed ROM at [mem 0x000c0000-0x000dffff][0m
[2mclient1 # [    0.321858] ACPI: PCI: Interrupt link LNKA configured for IRQ 10[0m
[2mclient1 # [    0.322017] ACPI: PCI: Interrupt link LNKB configured for IRQ 10[0m
[2mclient2 # [    0.285705] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient1 # [    0.322722] ACPI: PCI: Interrupt link LNKC configured for IRQ 11[0m
[2mserver # [    0.244694] pci 0000:00:03.0: [1af4:1000] type 00 class 0x020000[0m
[2mclient1 # [    0.322982] ACPI: PCI: Interrupt link LNKD configured for IRQ 11[0m
[2mclient1 # [    0.323670] ACPI: PCI: Interrupt link LNKS configured for IRQ 9[0m
[2mclient2 # [    0.287510] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f][0m
[2mclient1 # [    0.324293] iommu: Default domain type: Translated[0m
[2mserver # [    0.246257] pci 0000:00:03.0: reg 0x10: [io  0xc120-0xc13f][0m
[2mclient1 # [    0.324808] iommu: DMA domain TLB invalidation policy: lazy mode[0m
[2mclient2 # [    0.288691] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff][0m
[2mclient1 # [    0.325046] pci 0000:00:02.0: vgaarb: setting as boot VGA device[0m
[2mclient1 # [    0.325666] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none[0m
[2mserver # [    0.247875] pci 0000:00:03.0: reg 0x14: [mem 0xfebd1000-0xfebd1fff][0m
[2mclient1 # [    0.325905] pci 0000:00:02.0: vgaarb: bridge control possible[0m
[2mclient1 # [    0.326500] vgaarb: loaded[0m
[2mclient1 # [    0.328174] NetLabel: Initializing[0m
[2mclient1 # [    0.328599] NetLabel:  domain hash size = 128[0m
[2mclient1 # [    0.328905] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO[0m
[2mclient1 # [    0.329538] NetLabel:  unlabeled traffic allowed by default[0m
[2mclient1 # [    0.329905] PCI: Using ACPI for IRQ routing[0m
[2mclient1 # [    0.330726] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0[0m
[2mclient1 # [    0.330903] hpet0: 3 comparators, 64-bit 100.000000 MHz counter[0m
[2mclient2 # [    0.293430] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref][0m
[2mserver # [    0.251255] pci 0000:00:03.0: reg 0x20: [mem 0xfe000000-0xfe003fff 64bit pref][0m
[2mclient2 # [    0.295341] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000[0m
[2mclient1 # [    0.333026] clocksource: Switched to clocksource kvm-clock[0m
[2mclient2 # [    0.296693] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f][0m
[2mserver # [    0.253257] pci 0000:00:03.0: reg 0x30: [mem 0xfeb40000-0xfeb7ffff pref][0m
[2mclient2 # [    0.298315] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff][0m
[2mserver # [    0.255203] pci 0000:00:04.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mserver # [    0.256258] pci 0000:00:04.0: reg 0x10: [io  0xc140-0xc15f][0m
[2mserver # [    0.260784] pci 0000:00:04.0: reg 0x20: [mem 0xfe004000-0xfe007fff 64bit pref][0m
[2mclient2 # [    0.302699] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref][0m
[2mserver # [    0.263089] pci 0000:00:05.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient2 # [    0.305452] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000[0m
[2mclient2 # [    0.306697] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf][0m
[2mserver # [    0.264259] pci 0000:00:05.0: reg 0x10: [io  0xc080-0xc0bf][0m
[2mclient2 # [    0.308058] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff][0m
[2mserver # [    0.266186] pci 0000:00:05.0: reg 0x14: [mem 0xfebd2000-0xfebd2fff][0m
[2mclient1 # [    0.352090] VFS: Disk quotas dquot_6.6.0[0m
[2mclient1 # [    0.352575] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)[0m
[2mclient1 # [    0.353523] pnp: PnP ACPI init[0m
[2mclient1 # [    0.354424] pnp: PnP ACPI: found 6 devices[0m
[2mclient2 # [    0.311607] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref][0m
[2mserver # [    0.269676] pci 0000:00:05.0: reg 0x20: [mem 0xfe008000-0xfe00bfff 64bit pref][0m
[2mclient2 # [    0.312507] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref][0m
[2mserver # [    0.272171] pci 0000:00:06.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient2 # [    0.313702] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000[0m
[2mserver # [    0.273260] pci 0000:00:06.0: reg 0x10: [io  0xc160-0xc17f][0m
[2mclient2 # [    0.315990] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff][0m
[2mclient1 # [    0.363966] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns[0m
[2mclient1 # [    0.364944] clocksource: Switched to clocksource acpi_pm[0m
[2mserver # [    0.275258] pci 0000:00:06.0: reg 0x14: [mem 0xfebd3000-0xfebd3fff][0m
[2mclient1 # [    0.365571] NET: Registered PF_INET protocol family[0m
[2mclient1 # [    0.366271] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)[0m
[2mclient2 # [    0.321309] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref][0m
[2mserver # [    0.278742] pci 0000:00:06.0: reg 0x20: [mem 0xfe00c000-0xfe00ffff 64bit pref][0m
[2mclient2 # [    0.323428] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000[0m
[2mserver # [    0.281262] pci 0000:00:07.0: [1af4:1009] type 00 class 0x000200[0m
[2mclient1 # [    0.372715] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mclient2 # [    0.324696] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff][0m
[2mclient1 # [    0.373671] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)[0m
[2mclient1 # [    0.374664] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)[0m
[2mserver # [    0.283257] pci 0000:00:07.0: reg 0x10: [io  0xc180-0xc19f][0m
[2mclient2 # [    0.326259] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff][0m
[2mclient1 # [    0.376115] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)[0m
[2mclient1 # [    0.377114] TCP: Hash tables configured (established 8192 bind 8192)[0m
[2mclient1 # [    0.378058] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)[0m
[2mclient1 # [    0.378976] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mclient1 # [    0.379772] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.285829] pci 0000:00:07.0: reg 0x14: [mem 0xfebd4000-0xfebd4fff][0m
[2mclient1 # [    0.380676] NET: Registered PF_UNIX/PF_LOCAL protocol family[0m
[2mclient1 # [    0.381346] NET: Registered PF_XDP protocol family[0m
[2mclient2 # [    0.331265] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref][0m
[2mclient1 # [    0.382293] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window][0m
[2mclient1 # [    0.383054] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window][0m
[2mclient1 # [    0.383820] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window][0m
[2mclient2 # [    0.333784] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mclient1 # [    0.384582] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    0.289215] pci 0000:00:07.0: reg 0x20: [mem 0xfe010000-0xfe013fff 64bit pref][0m
[2mclient1 # [    0.385437] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window][0m
[2mclient2 # [    0.335256] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df][0m
[2mclient1 # [    0.386307] pci 0000:00:01.0: PIIX3: Enabling Passive Release[0m
[2mclient1 # [    0.387118] pci 0000:00:00.0: Limiting direct PCI/PCI transfers[0m
[2mserver # [    0.291185] pci 0000:00:08.0: [1af4:1001] type 00 class 0x010000[0m
[2mclient1 # [    0.387740] pci 0000:00:01.0: Activating ISA DMA hang workarounds[0m
[2mclient2 # [    0.337694] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref][0m
[2mserver # [    0.292258] pci 0000:00:08.0: reg 0x10: [io  0xc000-0xc07f][0m
[2mserver # [    0.294204] pci 0000:00:08.0: reg 0x14: [mem 0xfebd5000-0xfebd5fff][0m
[2mclient2 # [    0.341179] ACPI: PCI: Interrupt link LNKA configured for IRQ 10[0m
[2mclient2 # [    0.341789] ACPI: PCI: Interrupt link LNKB configured for IRQ 10[0m
[2mclient2 # [    0.342481] ACPI: PCI: Interrupt link LNKC configured for IRQ 11[0m
[2mclient2 # [    0.342754] ACPI: PCI: Interrupt link LNKD configured for IRQ 11[0m
[2mserver # [    0.296637] pci 0000:00:08.0: reg 0x20: [mem 0xfe014000-0xfe017fff 64bit pref][0m
[2mclient2 # [    0.343430] ACPI: PCI: Interrupt link LNKS configured for IRQ 9[0m
[2mclient2 # [    0.344143] iommu: Default domain type: Translated[0m
[2mclient2 # [    0.344693] iommu: DMA domain TLB invalidation policy: lazy mode[0m
[2mserver # [    0.299130] pci 0000:00:09.0: [1af4:1000] type 00 class 0x020000[0m
[2mclient2 # [    0.345517] pci 0000:00:02.0: vgaarb: setting as boot VGA device[0m
[2mclient1 # [    0.400853] ACPI: \_SB_.LNKD: Enabled at IRQ 11[0m
[2mclient2 # [    0.345684] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none[0m
[2mclient2 # [    0.345700] pci 0000:00:02.0: vgaarb: bridge control possible[0m
[2mclient2 # [    0.346366] vgaarb: loaded[0m
[2mclient2 # [    0.347950] NetLabel: Initializing[0m
[2mclient2 # [    0.348356] NetLabel:  domain hash size = 128[0m
[2mserver # [    0.300263] pci 0000:00:09.0: reg 0x10: [io  0xc1a0-0xc1bf][0m
[2mclient2 # [    0.348695] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO[0m
[2mclient2 # [    0.349360] NetLabel:  unlabeled traffic allowed by default[0m
[2mserver # [    0.302263] pci 0000:00:09.0: reg 0x14: [mem 0xfebd6000-0xfebd6fff][0m
[2mclient2 # [    0.349710] PCI: Using ACPI for IRQ routing[0m
[2mclient2 # [    0.350568] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0[0m
[2mclient2 # [    0.350698] hpet0: 3 comparators, 64-bit 100.000000 MHz counter[0m
[2mserver # [    0.305190] pci 0000:00:09.0: reg 0x20: [mem 0xfe018000-0xfe01bfff 64bit pref][0m
[2mserver # [    0.306184] pci 0000:00:09.0: reg 0x30: [mem 0xfeb80000-0xfebbffff pref][0m
[2mclient1 # [    0.411847] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x720 took 22820 usecs[0m
[2mclient1 # [    0.412795] PCI: CLS 0 bytes, default 64[0m
[2mclient2 # [    0.354815] clocksource: Switched to clocksource kvm-clock[0m
[2mserver # [    0.307263] pci 0000:00:0a.0: [1af4:1052] type 00 class 0x090000[0m
[2mclient1 # [    0.413403] Trying to unpack rootfs image as initramfs...[0m
[2mclient1 # [    0.417061] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mserver # [    0.310254] pci 0000:00:0a.0: reg 0x14: [mem 0xfebd7000-0xfebd7fff][0m
[2mclient1 # [    0.420291] Initialise system trusted keyrings[0m
[2mserver # [    0.312531] pci 0000:00:0a.0: reg 0x20: [mem 0xfe01c000-0xfe01ffff 64bit pref][0m
[2mclient1 # [    0.422645] workingset: timestamp_bits=40 max_order=18 bucket_order=0[0m
[2mserver # [    0.315216] pci 0000:00:0b.0: [1af4:1003] type 00 class 0x078000[0m
[2mclient1 # [    0.424729] zbud: loaded[0m
[2mserver # [    0.316261] pci 0000:00:0b.0: reg 0x10: [io  0xc0c0-0xc0ff][0m
[2mclient1 # [    0.425495] Key type asymmetric registered[0m
[2mclient1 # [    0.429067] Asymmetric key parser 'x509' registered[0m
[2mclient2 # [    0.369988] VFS: Disk quotas dquot_6.6.0[0m
[2mclient2 # [    0.370655] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)[0m
[2mclient2 # [    0.371725] pnp: PnP ACPI init[0m
[2mclient1 # [    0.429734] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)[0m
[2mserver # [    0.317903] pci 0000:00:0b.0: reg 0x14: [mem 0xfebd8000-0xfebd8fff][0m
[2mclient2 # [    0.372669] pnp: PnP ACPI: found 6 devices[0m
[2mclient1 # [    0.434317] io scheduler mq-deadline registered[0m
[2mclient1 # [    0.434840] io scheduler kyber registered[0m
[2mserver # [    0.321964] pci 0000:00:0b.0: reg 0x20: [mem 0xfe020000-0xfe023fff 64bit pref][0m
[2mclient1 # [    0.435698] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled[0m
[2mclient1 # [    0.437216] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A[0m
[2mserver # [    0.324352] pci 0000:00:0c.0: [1af4:1005] type 00 class 0x00ff00[0m
[2mclient2 # [    0.382424] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns[0m
[2mclient2 # [    0.383505] clocksource: Switched to clocksource acpi_pm[0m
[2mclient2 # [    0.384256] NET: Registered PF_INET protocol family[0m
[2mclient2 # [    0.385040] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)[0m
[2mserver # [    0.327213] pci 0000:00:0c.0: reg 0x10: [io  0xc1c0-0xc1df][0m
[2mclient1 # [    0.445608] ashmem: initialized[0m
[2mclient1 # [    0.446261] drop_monitor: Initializing network drop monitor service[0m
[2mclient1 # [    0.447779] NET: Registered PF_INET6 protocol family[0m
[2mserver # [    0.330602] pci 0000:00:0c.0: reg 0x20: [mem 0xfe024000-0xfe027fff 64bit pref][0m
[2mclient2 # [    0.391992] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mserver # [    0.333729] ACPI: PCI: Interrupt link LNKA configured for IRQ 10[0m
[2mclient2 # [    0.393144] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)[0m
[2mclient2 # [    0.394747] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)[0m
[2mserver # [    0.335476] ACPI: PCI: Interrupt link LNKB configured for IRQ 10[0m
[2mclient2 # [    0.397251] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)[0m
[2mclient2 # [    0.398329] TCP: Hash tables configured (established 8192 bind 8192)[0m
[2mclient2 # [    0.399477] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)[0m
[2mclient2 # [    0.400566] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.401395] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.402458] NET: Registered PF_UNIX/PF_LOCAL protocol family[0m
[2mclient2 # [    0.403266] NET: Registered PF_XDP protocol family[0m
[2mserver # [    0.336411] ACPI: PCI: Interrupt link LNKC configured for IRQ 11[0m
[2mserver # [    0.337294] ACPI: PCI: Interrupt link LNKD configured for IRQ 11[0m
[2mserver # [    0.338131] ACPI: PCI: Interrupt link LNKS configured for IRQ 9[0m
[2mserver # [    0.338672] iommu: Default domain type: Translated[0m
[2mserver # [    0.339251] iommu: DMA domain TLB invalidation policy: lazy mode[0m
[2mserver # [    0.340496] pci 0000:00:02.0: vgaarb: setting as boot VGA device[0m
[2mclient2 # [    0.403991] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window][0m
[2mclient2 # [    0.404848] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window][0m
[2mserver # [    0.341244] pci 0000:00:02.0: vgaarb: VGA device added: decodes=io+mem,owns=io+mem,locks=none[0m
[2mserver # [    0.341259] pci 0000:00:02.0: vgaarb: bridge control possible[0m
[2mclient2 # [    0.405670] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    0.342063] vgaarb: loaded[0m
[2mclient2 # [    0.406644] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window][0m
[2mserver # [    0.343622] NetLabel: Initializing[0m
[2mclient2 # [    0.407662] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window][0m
[2mclient2 # [    0.408851] pci 0000:00:01.0: PIIX3: Enabling Passive Release[0m
[2mclient2 # [    0.409648] pci 0000:00:00.0: Limiting direct PCI/PCI transfers[0m
[2mclient2 # [    0.410512] pci 0000:00:01.0: Activating ISA DMA hang workarounds[0m
[2mserver # [    0.344132] NetLabel:  domain hash size = 128[0m
[2mserver # [    0.344255] NetLabel:  protocols = UNLABELED CIPSOv4 CALIPSO[0m
[2mserver # [    0.345271] NetLabel:  unlabeled traffic allowed by default[0m
[2mserver # [    0.346025] PCI: Using ACPI for IRQ routing[0m
[2mserver # [    0.346690] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0[0m
[2mserver # [    0.347254] hpet0: 3 comparators, 64-bit 100.000000 MHz counter[0m
[2mserver # [    0.350387] clocksource: Switched to clocksource kvm-clock[0m
[2mclient2 # [    0.427531] ACPI: \_SB_.LNKD: Enabled at IRQ 11[0m
[2mserver # [    0.369515] VFS: Disk quotas dquot_6.6.0[0m
[2mserver # [    0.370137] VFS: Dquot-cache hash table entries: 512 (order 0, 4096 bytes)[0m
[2mserver # [    0.371172] pnp: PnP ACPI init[0m
[2mserver # [    0.375775] pnp: PnP ACPI: found 6 devices[0m
[2mclient2 # [    0.444028] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x720 took 31851 usecs[0m
[2mclient2 # [    0.445392] PCI: CLS 0 bytes, default 64[0m
[2mclient2 # [    0.446080] Trying to unpack rootfs image as initramfs...[0m
[2mserver # [    0.382793] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, max_idle_ns: 2085701024 ns[0m
[2mserver # [    0.383785] clocksource: Switched to clocksource acpi_pm[0m
[2mserver # [    0.384533] NET: Registered PF_INET protocol family[0m
[2mserver # [    0.385379] IP idents hash table entries: 16384 (order: 5, 131072 bytes, linear)[0m
[2mclient2 # [    0.468543] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mclient2 # [    0.470321] Initialise system trusted keyrings[0m
[2mserver # [    0.402606] tcp_listen_portaddr_hash hash table entries: 512 (order: 1, 8192 bytes, linear)[0m
[2mclient2 # [    0.471088] workingset: timestamp_bits=40 max_order=18 bucket_order=0[0m
[2mserver # [    0.403629] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)[0m
[2mserver # [    0.404543] TCP established hash table entries: 8192 (order: 4, 65536 bytes, linear)[0m
[2mclient2 # [    0.473431] zbud: loaded[0m
[2mclient2 # [    0.474353] Key type asymmetric registered[0m
[2mserver # [    0.406185] TCP bind hash table entries: 8192 (order: 5, 131072 bytes, linear)[0m
[2mclient2 # [    0.474977] Asymmetric key parser 'x509' registered[0m
[2mserver # [    0.407192] TCP: Hash tables configured (established 8192 bind 8192)[0m
[2mclient2 # [    0.475655] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)[0m
[2mserver # [    0.408326] MPTCP token hash table entries: 1024 (order: 2, 24576 bytes, linear)[0m
[2mclient2 # [    0.476948] io scheduler mq-deadline registered[0m
[2mclient2 # [    0.477516] io scheduler kyber registered[0m
[2mserver # [    0.409157] UDP hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mserver # [    0.409885] UDP-Lite hash table entries: 512 (order: 2, 16384 bytes, linear)[0m
[2mclient2 # [    0.478636] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled[0m
[2mserver # [    0.410735] NET: Registered PF_UNIX/PF_LOCAL protocol family[0m
[2mserver # [    0.411361] NET: Registered PF_XDP protocol family[0m
[2mclient2 # [    0.479784] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A[0m
[2mserver # [    0.411850] pci_bus 0000:00: resource 4 [io  0x0000-0x0cf7 window][0m
[2mserver # [    0.412561] pci_bus 0000:00: resource 5 [io  0x0d00-0xffff window][0m
[2mclient2 # [    0.481525] ashmem: initialized[0m
[2mserver # [    0.413163] pci_bus 0000:00: resource 6 [mem 0x000a0000-0x000bffff window][0m
[2mserver # [    0.413873] pci_bus 0000:00: resource 7 [mem 0x40000000-0xfebfffff window][0m
[2mclient2 # [    0.482103] drop_monitor: Initializing network drop monitor service[0m
[2mserver # [    0.414599] pci_bus 0000:00: resource 8 [mem 0x100000000-0x17fffffff window][0m
[2mclient2 # [    0.483173] NET: Registered PF_INET6 protocol family[0m
[2mserver # [    0.415396] pci 0000:00:01.0: PIIX3: Enabling Passive Release[0m
[2mserver # [    0.415999] pci 0000:00:00.0: Limiting direct PCI/PCI transfers[0m
[2mserver # [    0.416662] pci 0000:00:01.0: Activating ISA DMA hang workarounds[0m
[2mserver # [    0.426896] ACPI: \_SB_.LNKD: Enabled at IRQ 11[0m
[2mserver # [    0.437235] pci 0000:00:01.2: quirk_usb_early_handoff+0x0/0x720 took 19403 usecs[0m
[2mserver # [    0.438167] PCI: CLS 0 bytes, default 64[0m
[2mserver # [    0.438727] Trying to unpack rootfs image as initramfs...[0m
[2mserver # [    0.442379] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x19f0a19947c, max_idle_ns: 440795273916 ns[0m
[2mserver # [    0.444631] Initialise system trusted keyrings[0m
[2mserver # [    0.447352] workingset: timestamp_bits=40 max_order=18 bucket_order=0[0m
[2mserver # [    0.450502] zbud: loaded[0m
[2mserver # [    0.451169] Key type asymmetric registered[0m
[2mserver # [    0.453346] Asymmetric key parser 'x509' registered[0m
[2mserver # [    0.453915] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 251)[0m
[2mserver # [    0.458354] io scheduler mq-deadline registered[0m
[2mserver # [    0.458857] io scheduler kyber registered[0m
[2mserver # [    0.459713] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled[0m
[2mserver # [    0.460578] 00:04: ttyS0 at I/O 0x3f8 (irq = 4, base_baud = 115200) is a 16550A[0m
[2mserver # [    0.465847] ashmem: initialized[0m
[2mserver # [    0.466410] drop_monitor: Initializing network drop monitor service[0m
[2mserver # [    0.467497] NET: Registered PF_INET6 protocol family[0m
[2mclient1 # [    0.595697] Freeing initrd memory: 10892K[0m
[2mclient1 # [    0.597272] Segment Routing with IPv6[0m
[2mclient1 # [    0.597760] In-situ OAM (IOAM) with IPv6[0m
[2mclient1 # [    0.598822] IPI shorthand broadcast: enabled[0m
[2mclient1 # [    0.599703] registered taskstats version 1[0m
[2mclient1 # [    0.600271] Loading compiled-in X.509 certificates[0m
[2mclient1 # [    0.600839] zswap: loaded using pool lzo/zbud[0m
[2mclient1 # [    0.601570] Key type ._fscrypt registered[0m
[2mclient1 # [    0.602051] Key type .fscrypt registered[0m
[2mclient1 # [    0.602447] Key type fscrypt-provisioning registered[0m
[2mclient1 # [    0.603483] Unstable clock detected, switching default tracing clock to "global"[0m
[2mclient1 # [    0.603483] If you want to keep using the local clock, then add:[0m
[2mclient1 # [    0.603483]   "trace_clock=local"[0m
[2mclient1 # [    0.603483] on the kernel command line[0m
[2mclient1 # [    0.608767] Freeing unused kernel image (initmem) memory: 1772K[0m
[2mclient1 # [    0.609538] Write protecting the kernel read-only data: 22528k[0m
[2mclient1 # [    0.611712] Freeing unused kernel image (text/rodata gap) memory: 2040K[0m
[2mclient1 # [    0.613550] Freeing unused kernel image (rodata/data gap) memory: 892K[0m
[2mclient1 # [    0.614542] Run /init as init process[0m
[2mclient1 # [0m
[2mclient1 # [1;32m<<< NixOS Stage 1 >>>[0m[0m
[2mclient1 # [0m
[2mclient1 # loading module virtio_balloon...[0m
[2mclient2 # [    0.620817] Freeing initrd memory: 10892K[0m
[2mclient2 # [    0.622759] Segment Routing with IPv6[0m
[2mclient2 # [    0.623550] In-situ OAM (IOAM) with IPv6[0m
[2mclient2 # [    0.624788] IPI shorthand broadcast: enabled[0m
[2mclient1 # loading module virtio_console...[0m
[2mclient2 # [    0.626027] registered taskstats version 1[0m
[2mclient2 # [    0.626557] Loading compiled-in X.509 certificates[0m
[2mclient2 # [    0.627208] zswap: loaded using pool lzo/zbud[0m
[2mclient2 # [    0.628121] Key type ._fscrypt registered[0m
[2mclient2 # [    0.628600] Key type .fscrypt registered[0m
[2mclient2 # [    0.629063] Key type fscrypt-provisioning registered[0m
[2mclient2 # [    0.630072] Unstable clock detected, switching default tracing clock to "global"[0m
[2mclient2 # [    0.630072] If you want to keep using the local clock, then add:[0m
[2mclient2 # [    0.630072]   "trace_clock=local"[0m
[2mclient2 # [    0.630072] on the kernel command line[0m
[2mclient2 # [    0.635345] Freeing unused kernel image (initmem) memory: 1772K[0m
[2mclient1 # loading module virtio_rng...[0m
[2mclient2 # [    0.636176] Write protecting the kernel read-only data: 22528k[0m
[2mclient2 # [    0.638794] Freeing unused kernel image (text/rodata gap) memory: 2040K[0m
[2mclient2 # [    0.640912] Freeing unused kernel image (rodata/data gap) memory: 892K[0m
[2mclient2 # [    0.641765] Run /init as init process[0m
[2mclient2 # [0m
[2mclient2 # [1;32m<<< NixOS Stage 1 >>>[0m[0m
[2mclient2 # [0m
[2mclient1 # loading module dm_mod...[0m
[2mserver # [    0.581186] Freeing initrd memory: 10892K[0m
[2mserver # [    0.582681] Segment Routing with IPv6[0m
[2mserver # [    0.583151] In-situ OAM (IOAM) with IPv6[0m
[2mserver # [    0.584326] IPI shorthand broadcast: enabled[0m
[2mserver # [    0.585039] registered taskstats version 1[0m
[2mserver # [    0.585684] Loading compiled-in X.509 certificates[0m
[2mserver # [    0.586404] zswap: loaded using pool lzo/zbud[0m
[2mserver # [    0.587449] Key type ._fscrypt registered[0m
[2mserver # [    0.587893] Key type .fscrypt registered[0m
[2mserver # [    0.588463] Key type fscrypt-provisioning registered[0m
[2mserver # [    0.589663] Unstable clock detected, switching default tracing clock to "global"[0m
[2mserver # [    0.589663] If you want to keep using the local clock, then add:[0m
[2mserver # [    0.589663]   "trace_clock=local"[0m
[2mserver # [    0.589663] on the kernel command line[0m
[2mclient1 # [    0.719044] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com[0m
[2mserver # [    0.594802] Freeing unused kernel image (initmem) memory: 1772K[0m
[2mclient1 # running udev...[0m
[2mserver # [    0.595573] Write protecting the kernel read-only data: 22528k[0m
[2mserver # [    0.598015] Freeing unused kernel image (text/rodata gap) memory: 2040K[0m
[2mserver # [    0.599959] Freeing unused kernel image (rodata/data gap) memory: 892K[0m
[2mserver # [    0.600960] Run /init as init process[0m
[2mserver # [0m
[2mserver # [1;32m<<< NixOS Stage 1 >>>[0m[0m
[2mserver # [0m
[2mclient2 # loading module virtio_balloon...[0m
[2mclient1 # Starting version 250.4[0m
[2mserver # loading module virtio_balloon...[0m
[2mclient2 # loading module virtio_console...[0m
[2mclient2 # loading module virtio_rng...[0m
[2mserver # loading module virtio_console...[0m
[2mclient2 # loading module dm_mod...[0m
[2mserver # loading module virtio_rng...[0m
[2mclient1 # [    0.786340] rtc_cmos 00:05: RTC can wake from S4[0m
[2mclient1 # [    0.791080] rtc_cmos 00:05: registered as rtc0[0m
[2mclient1 # [    0.791602] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs[0m
[2mserver # loading module dm_mod...[0m
[2mclient2 # [    0.738145] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com[0m
[2mclient2 # running udev...[0m
[2mclient1 # [    0.806602] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12[0m
[2mserver # [    0.681768] device-mapper: ioctl: 4.45.0-ioctl (2021-03-22) initialised: dm-devel@redhat.com[0m
[2mclient1 # [    0.809704] serio: i8042 KBD port at 0x60,0x64 irq 1[0m
[2mserver # running udev...[0m
[2mclient1 # [    0.812318] serio: i8042 AUX port at 0x60,0x64 irq 12[0m
[2mclient2 # Starting version 250.4[0m
[2mserver # Starting version 250.4[0m
[2mclient2 # [    0.807135] rtc_cmos 00:05: RTC can wake from S4[0m
[2mserver # [    0.741017] rtc_cmos 00:05: RTC can wake from S4[0m
[2mserver # [    0.751619] rtc_cmos 00:05: registered as rtc0[0m
[2mclient2 # [    0.821041] rtc_cmos 00:05: registered as rtc0[0m
[2mclient2 # [    0.821629] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs[0m
[2mserver # [    0.753920] rtc_cmos 00:05: alarms up to one day, y3k, 242 bytes nvram, hpet irqs[0m
[2mclient2 # [    0.827346] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12[0m
[2mserver # [    0.760032] i8042: PNP: PS/2 Controller [PNP0303:KBD,PNP0f13:MOU] at 0x60,0x64 irq 1,12[0m
[2mclient2 # [    0.830425] serio: i8042 KBD port at 0x60,0x64 irq 1[0m
[2mserver # [    0.763512] serio: i8042 KBD port at 0x60,0x64 irq 1[0m
[2mserver # [    0.764103] serio: i8042 AUX port at 0x60,0x64 irq 12[0m
[2mclient2 # [    0.833041] serio: i8042 AUX port at 0x60,0x64 irq 12[0m
[2mclient1 # [    0.895738] SCSI subsystem initialized[0m
[2mclient1 # [    0.898797] ACPI: \_SB_.LNKC: Enabled at IRQ 10[0m
[2mclient1 # [    0.908080] ACPI: bus type USB registered[0m
[2mclient1 # [    0.915011] usbcore: registered new interface driver usbfs[0m
[2mclient1 # [    0.915793] usbcore: registered new interface driver hub[0m
[2mclient1 # [    0.923003] usbcore: registered new device driver usb[0m
[2mclient1 # [    0.948726] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver[0m
[2mserver # [    0.840715] ACPI: \_SB_.LNKC: Enabled at IRQ 10[0m
[2mclient2 # [    0.912504] SCSI subsystem initialized[0m
[2mclient2 # [    0.914150] ACPI: \_SB_.LNKC: Enabled at IRQ 10[0m
[2mserver # [    0.845945] SCSI subsystem initialized[0m
[2mclient1 # [    0.980555] uhci_hcd: USB Universal Host Controller Interface driver[0m
[2mserver # [    0.857224] ACPI: bus type USB registered[0m
[2mserver # [    0.857908] usbcore: registered new interface driver usbfs[0m
[2mserver # [    0.864338] usbcore: registered new interface driver hub[0m
[2mserver # [    0.864945] usbcore: registered new device driver usb[0m
[2mclient2 # [    0.933986] ACPI: bus type USB registered[0m
[2mclient2 # [    0.934559] usbcore: registered new interface driver usbfs[0m
[2mclient1 # [    0.998267] scsi host0: ata_piix[0m
[2mclient2 # [    0.939774] usbcore: registered new interface driver hub[0m
[2mclient2 # [    0.942764] usbcore: registered new device driver usb[0m
[2mclient1 # [    1.005168] scsi host1: ata_piix[0m
[2mclient1 # [    1.005634] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14[0m
[2mclient1 # [    1.006541] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15[0m
[2mclient1 # [    1.012549] ACPI: \_SB_.LNKA: Enabled at IRQ 10[0m
[2mserver # [    0.896014] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver[0m
[2mclient1 # [    1.026002] uhci_hcd 0000:00:01.2: UHCI Host Controller[0m
[2mclient1 # [    1.026737] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1[0m
[2mclient1 # [    1.027586] uhci_hcd 0000:00:01.2: detected 2 ports[0m
[2mclient1 # [    1.028557] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100[0m
[2mclient1 # [    1.029471] ACPI: \_SB_.LNKB: Enabled at IRQ 11[0m
[2mclient1 # [    1.030139] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15[0m
[2mclient1 # [    1.031078] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1[0m
[2mclient1 # [    1.031891] usb usb1: Product: UHCI Host Controller[0m
[2mclient1 # [    1.032503] usb usb1: Manufacturer: Linux 5.15.49 uhci_hcd[0m
[2mclient1 # [    1.033118] usb usb1: SerialNumber: 0000:00:01.2[0m
[2mclient2 # [    0.977961] ehci_hcd: USB 2.0 'Enhanced' Host Controller (EHCI) Driver[0m
[2mclient1 # [    1.038348] hub 1-0:1.0: USB hub found[0m
[2mclient1 # [    1.038769] hub 1-0:1.0: 2 ports detected[0m
[2mserver # [    0.921555] uhci_hcd: USB Universal Host Controller Interface driver[0m
[2mclient2 # [    0.999308] uhci_hcd: USB Universal Host Controller Interface driver[0m
[2mserver # [    0.936630] scsi host0: ata_piix[0m
[2mclient2 # [    1.009205] scsi host0: ata_piix[0m
[2mserver # [    0.941040] scsi host1: ata_piix[0m
[2mserver # [    0.941531] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14[0m
[2mserver # [    0.942389] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15[0m
[2mclient2 # [    1.013571] scsi host1: ata_piix[0m
[2mclient2 # [    1.014044] ata1: PATA max MWDMA2 cmd 0x1f0 ctl 0x3f6 bmdma 0xc1e0 irq 14[0m
[2mclient2 # [    1.014813] ata2: PATA max MWDMA2 cmd 0x170 ctl 0x376 bmdma 0xc1e8 irq 15[0m
[2mserver # [    0.949959] ACPI: \_SB_.LNKA: Enabled at IRQ 10[0m
[2mclient2 # [    1.022303] ACPI: \_SB_.LNKA: Enabled at IRQ 10[0m
[2mserver # [    0.962515] uhci_hcd 0000:00:01.2: UHCI Host Controller[0m
[2mserver # [    0.963138] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1[0m
[2mserver # [    0.964135] uhci_hcd 0000:00:01.2: detected 2 ports[0m
[2mserver # [    0.965359] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100[0m
[2mclient2 # [    1.034603] uhci_hcd 0000:00:01.2: UHCI Host Controller[0m
[2mserver # [    0.966482] ACPI: \_SB_.LNKB: Enabled at IRQ 11[0m
[2mclient2 # [    1.035231] uhci_hcd 0000:00:01.2: new USB bus registered, assigned bus number 1[0m
[2mclient2 # [    1.036128] uhci_hcd 0000:00:01.2: detected 2 ports[0m
[2mserver # [    0.967781] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15[0m
[2mclient2 # [    1.037049] uhci_hcd 0000:00:01.2: irq 11, io base 0x0000c100[0m
[2mserver # [    0.968899] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1[0m
[2mclient2 # [    1.037943] ACPI: \_SB_.LNKB: Enabled at IRQ 11[0m
[2mserver # [    0.969877] usb usb1: Product: UHCI Host Controller[0m
[2mserver # [    0.970570] usb usb1: Manufacturer: Linux 5.15.49 uhci_hcd[0m
[2mclient2 # [    1.039016] usb usb1: New USB device found, idVendor=1d6b, idProduct=0001, bcdDevice= 5.15[0m
[2mserver # [    0.971239] usb usb1: SerialNumber: 0000:00:01.2[0m
[2mclient2 # [    1.040074] usb usb1: New USB device strings: Mfr=3, Product=2, SerialNumber=1[0m
[2mclient2 # [    1.040856] usb usb1: Product: UHCI Host Controller[0m
[2mclient2 # [    1.041494] usb usb1: Manufacturer: Linux 5.15.49 uhci_hcd[0m
[2mclient2 # [    1.042221] usb usb1: SerialNumber: 0000:00:01.2[0m
[2mserver # [    0.976731] hub 1-0:1.0: USB hub found[0m
[2mserver # [    0.977289] hub 1-0:1.0: 2 ports detected[0m
[2mclient2 # [    1.048047] hub 1-0:1.0: USB hub found[0m
[2mclient2 # [    1.048667] hub 1-0:1.0: 2 ports detected[0m
[2mclient1 # [    1.166706] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100[0m
[2mclient1 # [    1.168420] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5[0m
[2mserver # [    1.097355] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100[0m
[2mserver # [    1.099192] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5[0m
[2mclient2 # [    1.169579] ata2.00: ATAPI: QEMU DVD-ROM, 2.5+, max UDMA/100[0m
[2mclient2 # [    1.171287] scsi 1:0:0:0: CD-ROM            QEMU     QEMU DVD-ROM     2.5+ PQ: 0 ANSI: 5[0m
[2mclient1 # [    1.263997] usb 1-1: new full-speed USB device number 2 using uhci_hcd[0m
[2mclient1 # [    1.292734] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0[0m
[2mserver # [    1.169988] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0[0m
[2mclient2 # [    1.255250] input: AT Translated Set 2 keyboard as /devices/platform/i8042/serio0/input/input0[0m
[2mclient1 # [    1.316133] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)[0m
[2mclient1 # [    1.318326] 9pnet: Installing 9P2000 support[0m
[2mserver # [    1.202324] usb 1-1: new full-speed USB device number 2 using uhci_hcd[0m
[2mclient2 # [    1.274758] usb 1-1: new full-speed USB device number 2 using uhci_hcd[0m
[2mserver # [    1.229988] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)[0m
[2mclient1 # [    1.373802] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray[0m
[2mserver # [    1.247627] 9pnet: Installing 9P2000 support[0m
[2mclient1 # [    1.374654] cdrom: Uniform CD-ROM driver Revision: 3.20[0m
[2mclient2 # [    1.317580] virtio_blk virtio5: [vda] 2097152 512-byte logical blocks (1.07 GB/1.00 GiB)[0m
[2mclient2 # [    1.325151] 9pnet: Installing 9P2000 support[0m
[2mserver # [    1.296843] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray[0m
[2mserver # [    1.297647] cdrom: Uniform CD-ROM driver Revision: 3.20[0m
[2mclient1 # [    1.431327] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00[0m
[2mclient1 # [    1.432477] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10[0m
[2mclient1 # [    1.433282] usb 1-1: Product: QEMU USB Tablet[0m
[2mclient1 # [    1.433825] usb 1-1: Manufacturer: QEMU[0m
[2mclient1 # [    1.434281] usb 1-1: SerialNumber: 28754-0000:00:01.2-1[0m
[2mclient2 # [    1.380424] sr 1:0:0:0: [sr0] scsi3-mmc drive: 4x/4x cd/rw xa/form2 tray[0m
[2mclient2 # [    1.381524] cdrom: Uniform CD-ROM driver Revision: 3.20[0m
[2mclient1 # [    1.449102] hid: raw HID events driver (C) Jiri Kosina[0m
[2mclient1 # [    1.466770] usbcore: registered new interface driver usbhid[0m
[2mclient1 # [    1.467626] usbhid: USB HID core driver[0m
[2mclient1 # [    1.481662] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2[0m
[2mclient1 # [    1.483445] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0[0m
[2mserver # [    1.370461] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00[0m
[2mserver # [    1.371386] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10[0m
[2mserver # [    1.372375] usb 1-1: Product: QEMU USB Tablet[0m
[2mserver # [    1.372956] usb 1-1: Manufacturer: QEMU[0m
[2mserver # [    1.373432] usb 1-1: SerialNumber: 28754-0000:00:01.2-1[0m
[2mclient2 # [    1.444544] usb 1-1: New USB device found, idVendor=0627, idProduct=0001, bcdDevice= 0.00[0m
[2mclient2 # [    1.445678] usb 1-1: New USB device strings: Mfr=1, Product=3, SerialNumber=10[0m
[2mclient2 # [    1.446465] usb 1-1: Product: QEMU USB Tablet[0m
[2mclient2 # [    1.447115] usb 1-1: Manufacturer: QEMU[0m
[2mclient2 # [    1.447522] usb 1-1: SerialNumber: 28754-0000:00:01.2-1[0m
[2mserver # [    1.392555] hid: raw HID events driver (C) Jiri Kosina[0m
[2mclient2 # [    1.461298] hid: raw HID events driver (C) Jiri Kosina[0m
[2mserver # [    1.411620] usbcore: registered new interface driver usbhid[0m
[2mserver # [    1.412339] usbhid: USB HID core driver[0m
[2mclient2 # [    1.482284] usbcore: registered new interface driver usbhid[0m
[2mclient2 # [    1.483130] usbhid: USB HID core driver[0m
[2mserver # [    1.425005] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2[0m
[2mclient2 # [    1.494331] input: QEMU QEMU USB Tablet as /devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2[0m
[2mserver # [    1.426756] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0[0m
[2mclient2 # [    1.496175] hid-generic 0003:0627:0001.0001: input,hidraw0: USB HID v0.01 Mouse [QEMU QEMU USB Tablet] on usb-0000:00:01.2-1/input0[0m
[2mclient1 # kbd_mode: KDSKBMODE: Inappropriate ioctl for device[0m
[2mclient1 # %Gstarting device mapper and LVM...[0m
[2mclient1 # mke2fs 1.46.5 (30-Dec-2021)[0m
[2mclient1 # Discarding device blocks:      0/262144             done[0m
[2mclient1 # Creating filesystem with 262144 4k blocks and 65536 inodes[0m
[2mclient1 # Filesystem UUID: bcc96667-3aef-4fea-a861-27a694a73f31[0m
[2mclient1 # Superblock backups stored on blocks:[0m
[2mclient1 # 	32768, 98304, 163840, 229376[0m
[2mclient1 # [0m
[2mclient1 # Allocating group tables: 0/8   done[0m
[2mserver # kbd_mode: KDSKBMODE: Inappropriate ioctl for device[0m
[2mserver # %Gstarting device mapper and LVM...[0m
[2mclient1 # Writing inode tables: 0/8   done[0m
[2mclient2 # kbd_mode: KDSKBMODE: Inappropriate ioctl for device[0m
[2mclient1 # Creating journal (8192 blocks): done[0m
[2mclient2 # %Gstarting device mapper and LVM...[0m
[2mserver # mke2fs 1.46.5 (30-Dec-2021)[0m
[2mserver # Discarding device blocks:      0/262144             done[0m
[2mserver # Creating filesystem with 262144 4k blocks and 65536 inodes[0m
[2mserver # Filesystem UUID: b31f4ec3-9b2c-4834-b1bc-7a4498a6d1f4[0m
[2mserver # Superblock backups stored on blocks:[0m
[2mserver # 	32768, 98304, 163840, 229376[0m
[2mclient1 # Writing superblocks and filesystem accounting information: 0/8   done[0m
[2mserver # [0m
[2mclient1 # [0m
[2mserver # Allocating group tables: 0/8   done[0m
[2mclient2 # mke2fs 1.46.5 (30-Dec-2021)[0m
[2mclient2 # Discarding device blocks:      0/262144             done[0m
[2mclient1 # checking /dev/vda...[0m
[2mclient2 # Creating filesystem with 262144 4k blocks and 65536 inodes[0m
[2mclient2 # Filesystem UUID: 08eeb75b-9bd3-498b-adc6-b7d99783715b[0m
[2mclient2 # Superblock backups stored on blocks:[0m
[2mclient2 # 	32768, 98304, 163840, 229376[0m
[2mclient2 # [0m
[2mclient2 # Allocating group tables: 0/8   done[0m
[2mclient1 # fsck (busybox 1.35.0)[0m
[2mclient1 # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda[0m
[2mclient1 # /dev/vda: clean, 11/65536 files, 12955/262144 blocks[0m
[2mserver # Writing inode tables: 0/8   done[0m
[2mserver # Creating journal (8192 blocks): done[0m
[2mclient1 # mounting /dev/vda on /...[0m
[2mserver # Writing superblocks and filesystem accounting information: 0/8   done[0m
[2mserver # [0m
[2mclient2 # Writing inode tables: 0/8   done[0m
[2mclient2 # Creating journal (8192 blocks): done[0m
[2mserver # checking /dev/vda...[0m
[2mserver # fsck (busybox 1.35.0)[0m
[2mserver # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda[0m
[2mclient2 # Writing superblocks and filesystem accounting information: 0/8   done[0m
[2mclient2 # [0m
[2mserver # /dev/vda: clean, 11/65536 files, 12955/262144 blocks[0m
[2mclient2 # checking /dev/vda...[0m
[2mclient2 # fsck (busybox 1.35.0)[0m
[2mserver # mounting /dev/vda on /...[0m
[2mclient2 # [fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/vda[0m
[2mclient2 # /dev/vda: clean, 11/65536 files, 12955/262144 blocks[0m
[2mclient2 # mounting /dev/vda on /...[0m
[2mclient1 # [    1.908617] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.[0m
[2mclient1 # mounting nix-store on /nix/.ro-store...[0m
[2mclient1 # [    1.942409] FS-Cache: Loaded[0m
[2mclient1 # [    1.950363] 9p: Installing v9fs 9p2000 file system support[0m
[2mclient1 # [    1.951323] FS-Cache: Netfs '9p' registered for caching[0m
[2mserver # [    1.844360] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.[0m
[2mclient1 # mounting tmpfs on /nix/.rw-store...[0m
[2mclient2 # [    1.924972] EXT4-fs (vda): mounted filesystem with ordered data mode. Opts: (null). Quota mode: none.[0m
[2mserver # mounting nix-store on /nix/.ro-store...[0m
[2mclient1 # mounting shared on /tmp/shared...[0m
[2mclient2 # mounting nix-store on /nix/.ro-store...[0m
[2mserver # [    1.875737] FS-Cache: Loaded[0m
[2mclient1 # mounting xchg on /tmp/xchg...[0m
[2mclient1 # mounting overlay filesystem on /nix/store...[0m
[2mserver # [    1.885825] 9p: Installing v9fs 9p2000 file system support[0m
[2mclient2 # [    1.955035] FS-Cache: Loaded[0m
[2mserver # [    1.886583] FS-Cache: Netfs '9p' registered for caching[0m
[2mclient2 # [    1.963637] 9p: Installing v9fs 9p2000 file system support[0m
[2mclient2 # [    1.964352] FS-Cache: Netfs '9p' registered for caching[0m
[2mserver # mounting tmpfs on /nix/.rw-store...[0m
[2mclient2 # mounting tmpfs on /nix/.rw-store...[0m
[2mserver # mounting shared on /tmp/shared...[0m
[2mclient2 # mounting shared on /tmp/shared...[0m
[2mserver # mounting xchg on /tmp/xchg...[0m
[2mclient2 # mounting xchg on /tmp/xchg...[0m
[2mserver # mounting overlay filesystem on /nix/store...[0m
[2mclient2 # mounting overlay filesystem on /nix/store...[0m
[2mclient1 # [0m
[2mclient1 # [1;32m<<< NixOS Stage 2 >>>[0m[0m
[2mclient1 # [0m
[2mclient2 # [0m
[2mclient2 # [1;32m<<< NixOS Stage 2 >>>[0m[0m
[2mclient2 # [0m
[2mclient1 # [    2.262039] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mserver # [0m
[2mserver # [1;32m<<< NixOS Stage 2 >>>[0m[0m
[2mserver # [0m
[2mclient1 # [    2.268264] booting system configuration /nix/store/a4ffbvvpm2rbpj4qqvw9rnz54d0nxnmn-nixos-system-client1-22.11.git.efea022d6feM[0m
[2mclient2 # [    2.219039] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mclient2 # [    2.222634] booting system configuration /nix/store/xg763vmq9vhyghi9n6jdzmr2fy3px9h1-nixos-system-client2-22.11.git.efea022d6feM[0m
[2mserver # [    2.171706] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mserver # [    2.176440] booting system configuration /nix/store/fwbfwazqyvp302bp4bfm98akryph2zmf-nixos-system-server-22.11.git.efea022d6feM[0m
[2mclient1 # running activation script...[0m
[2mclient2 # running activation script...[0m
[2mserver # running activation script...[0m
[2mserver # setting up /etc...[0m
[2mclient2 # setting up /etc...[0m
[2mclient1 # setting up /etc...[0m
[2mclient2 # starting systemd...[0m
[2mclient1 # starting systemd...[0m
[2mserver # starting systemd...[0m
[2mserver # [    5.410734] systemd[1]: Inserted module 'autofs4'[0m
[2mclient2 # [    5.484775] systemd[1]: Inserted module 'autofs4'[0m
[2mclient1 # [    5.550262] systemd[1]: Inserted module 'autofs4'[0m
[2mclient2 # [    5.542353] systemd[1]: systemd 250.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)[0m
[2mclient2 # [    5.546097] systemd[1]: Detected virtualization kvm.[0m
[2mclient2 # [    5.546752] systemd[1]: Detected architecture x86-64.[0m
[2mclient2 # [    5.551121] systemd[1]: Initializing machine ID from random generator.[0m
[2mserver # [    5.482971] systemd[1]: systemd 250.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)[0m
[2mserver # [    5.486601] systemd[1]: Detected virtualization kvm.[0m
[2mserver # [    5.487238] systemd[1]: Detected architecture x86-64.[0m
[2mclient1 # [    5.613295] systemd[1]: systemd 250.4 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBFDISK +PCRE2 -PWQUALITY -P11KIT -QRENCODE +BZIP2 +LZ4 +XZ +ZLIB +ZSTD -BPF_FRAMEWORK -XKBCOMMON +UTMP -SYSVINIT default-hierarchy=unified)[0m
[2mclient1 # [    5.616988] systemd[1]: Detected virtualization kvm.[0m
[2mclient1 # [    5.617519] systemd[1]: Detected architecture x86-64.[0m
[2mserver # [    5.491606] systemd[1]: Initializing machine ID from random generator.[0m
[2mclient1 # [    5.623570] systemd[1]: Initializing machine ID from random generator.[0m
[2mclient2 # [    5.722168] systemd-fstab-generator[441]: Checking was requested for "nix-store", but it is not a device.[0m
[2mclient2 # [    5.726186] systemd-fstab-generator[441]: Checking was requested for "shared", but it is not a device.[0m
[2mclient1 # [    5.785749] systemd-fstab-generator[441]: Checking was requested for "nix-store", but it is not a device.[0m
[2mclient2 # [    5.729023] systemd-fstab-generator[441]: Checking was requested for "xchg", but it is not a device.[0m
[2mclient1 # [    5.797226] systemd-fstab-generator[441]: Checking was requested for "shared", but it is not a device.[0m
[2mclient1 # [    5.806129] systemd-fstab-generator[441]: Checking was requested for "xchg", but it is not a device.[0m
[2mserver # [    5.686508] systemd-fstab-generator[441]: Checking was requested for "nix-store", but it is not a device.[0m
[2mserver # [    5.688649] systemd-fstab-generator[441]: Checking was requested for "shared", but it is not a device.[0m
[2mserver # [    5.693520] systemd-fstab-generator[441]: Checking was requested for "xchg", but it is not a device.[0m
[2mclient2 # [    6.260894] systemd[1]: Queued start job for default target Multi-User System.[0m
[2mclient2 # [    6.275253] systemd[1]: Created slice Slice /system/getty.[0m
[2mclient2 # [    6.281294] systemd[1]: Created slice Slice /system/modprobe.[0m
[2mclient2 # [    6.286548] systemd[1]: Created slice User and Session Slice.[0m
[2mclient2 # [    6.287967] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mclient2 # [    6.289289] systemd[1]: Started Forward Password Requests to Wall Directory Watch.[0m
[2mclient1 # [    6.348789] systemd[1]: Queued start job for default target Multi-User System.[0m
[2mclient2 # [    6.290625] systemd[1]: Reached target Local Encrypted Volumes.[0m
[2mclient2 # [    6.291674] systemd[1]: Reached target Containers.[0m
[2mclient2 # [    6.292587] systemd[1]: Reached target Path Units.[0m
[2mclient2 # [    6.293564] systemd[1]: Reached target Remote File Systems.[0m
[2mclient2 # [    6.294374] systemd[1]: Reached target Slice Units.[0m
[2mclient2 # [    6.295154] systemd[1]: Reached target Swaps.[0m
[2mclient1 # [    6.361753] systemd[1]: Created slice Slice /system/getty.[0m
[2mclient2 # [    6.303441] systemd[1]: Listening on Process Core Dump Socket.[0m
[2mclient2 # [    6.305540] systemd[1]: Listening on Journal Audit Socket.[0m
[2mclient2 # [    6.306781] systemd[1]: Listening on Journal Socket (/dev/log).[0m
[2mclient2 # [    6.307928] systemd[1]: Listening on Journal Socket.[0m
[2mclient1 # [    6.366447] systemd[1]: Created slice Slice /system/modprobe.[0m
[2mclient2 # [    6.311512] systemd[1]: Listening on udev Control Socket.[0m
[2mclient1 # [    6.371222] systemd[1]: Created slice User and Session Slice.[0m
[2mclient2 # [    6.312923] systemd[1]: Listening on udev Kernel Socket.[0m
[2mclient1 # [    6.372699] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mclient1 # [    6.374043] systemd[1]: Started Forward Password Requests to Wall Directory Watch.[0m
[2mclient1 # [    6.375307] systemd[1]: Reached target Local Encrypted Volumes.[0m
[2mclient1 # [    6.376214] systemd[1]: Reached target Containers.[0m
[2mclient1 # [    6.376958] systemd[1]: Reached target Path Units.[0m
[2mclient1 # [    6.377638] systemd[1]: Reached target Remote File Systems.[0m
[2mclient2 # [    6.319249] systemd[1]: Mounting Huge Pages File System...[0m
[2mclient1 # [    6.378411] systemd[1]: Reached target Slice Units.[0m
[2mclient1 # [    6.379088] systemd[1]: Reached target Swaps.[0m
[2mclient1 # [    6.385575] systemd[1]: Listening on Process Core Dump Socket.[0m
[2mclient2 # [    6.329107] systemd[1]: Mounting POSIX Message Queue File System...[0m
[2mclient1 # [    6.388374] systemd[1]: Listening on Journal Audit Socket.[0m
[2mclient1 # [    6.389444] systemd[1]: Listening on Journal Socket (/dev/log).[0m
[2mclient1 # [    6.390518] systemd[1]: Listening on Journal Socket.[0m
[2mclient1 # [    6.393031] systemd[1]: Listening on udev Control Socket.[0m
[2mclient1 # [    6.393969] systemd[1]: Listening on udev Kernel Socket.[0m
[2mclient2 # [    6.338284] systemd[1]: Mounting Kernel Debug File System...[0m
[2mclient1 # [    6.399341] systemd[1]: Mounting Huge Pages File System...[0m
[2mserver # [    6.273891] systemd[1]: Queued start job for default target Multi-User System.[0m
[2mclient1 # [    6.407795] systemd[1]: Mounting POSIX Message Queue File System...[0m
[2mserver # [    6.286768] systemd[1]: Created slice Slice /system/getty.[0m
[2mclient2 # [    6.356816] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mserver # [    6.291777] systemd[1]: Created slice Slice /system/modprobe.[0m
[2mserver # [    6.297089] systemd[1]: Created slice User and Session Slice.[0m
[2mclient1 # [    6.424472] systemd[1]: Mounting Kernel Debug File System...[0m
[2mserver # [    6.298650] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.[0m
[2mserver # [    6.299972] systemd[1]: Started Forward Password Requests to Wall Directory Watch.[0m
[2mserver # [    6.301159] systemd[1]: Reached target Local Encrypted Volumes.[0m
[2mserver # [    6.302019] systemd[1]: Reached target Containers.[0m
[2mclient2 # [    6.370339] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mserver # [    6.302732] systemd[1]: Reached target Path Units.[0m
[2mserver # [    6.303531] systemd[1]: Reached target Remote File Systems.[0m
[2mserver # [    6.304340] systemd[1]: Reached target Slice Units.[0m
[2mserver # [    6.304989] systemd[1]: Reached target Swaps.[0m
[2mserver # [    6.313311] systemd[1]: Listening on Process Core Dump Socket.[0m
[2mclient1 # [    6.441413] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mserver # [    6.315231] systemd[1]: Listening on Journal Audit Socket.[0m
[2mserver # [    6.316398] systemd[1]: Listening on Journal Socket (/dev/log).[0m
[2mserver # [    6.317453] systemd[1]: Listening on Journal Socket.[0m
[2mclient2 # [    6.387082] systemd[1]: Starting Load Kernel Module drm...[0m
[2mserver # [    6.320463] systemd[1]: Listening on udev Control Socket.[0m
[2mserver # [    6.321646] systemd[1]: Listening on udev Kernel Socket.[0m
[2mclient1 # [    6.453006] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mserver # [    6.327359] systemd[1]: Mounting Huge Pages File System...[0m
[2mclient2 # [    6.402046] systemd[1]: Starting Load Kernel Module fuse...[0m
[2mserver # [    6.335329] systemd[1]: Mounting POSIX Message Queue File System...[0m
[2mclient1 # [    6.466854] systemd[1]: Starting Load Kernel Module drm...[0m
[2mserver # [    6.349582] systemd[1]: Mounting Kernel Debug File System...[0m
[2mclient1 # [    6.480140] systemd[1]: Starting Load Kernel Module fuse...[0m
[2mserver # [    6.360793] systemd[1]: Starting Create List of Static Device Nodes...[0m
[2mclient2 # [    6.430220] systemd[1]: Starting mount-pstore.service...[0m
[2mclient2 # [    6.436239] systemd[1]: File System Check on Root Device was skipped because of a failed condition check (ConditionPathIsReadWrite=!/).[0m
[2mserver # [    6.373938] systemd[1]: Starting Load Kernel Module configfs...[0m
[2mclient1 # [    6.512095] systemd[1]: Starting mount-pstore.service...[0m
[2mserver # [    6.388527] systemd[1]: Starting Load Kernel Module drm...[0m
[2mclient1 # [    6.518621] systemd[1]: File System Check on Root Device was skipped because of a failed condition check (ConditionPathIsReadWrite=!/).[0m
[2mserver # [    6.401204] systemd[1]: Starting Load Kernel Module fuse...[0m
[2mclient2 # [    6.487898] systemd[1]: Starting Journal Service...[0m
[2mclient2 # [    6.491494] Linux agpgart interface v0.103[0m
[2mclient2 # [    6.492482] fuse: init (API version 7.34)[0m
[2mserver # [    6.440985] systemd[1]: Starting mount-pstore.service...[0m
[2mclient1 # [    6.569410] fuse: init (API version 7.34)[0m
[2mclient1 # [    6.575558] Linux agpgart interface v0.103[0m
[2mserver # [    6.451981] systemd[1]: File System Check on Root Device was skipped because of a failed condition check (ConditionPathIsReadWrite=!/).[0m
[2mclient1 # [    6.584721] systemd[1]: Starting Journal Service...[0m
[2mclient2 # [    6.540983] systemd[1]: Starting Load Kernel Modules...[0m
[2mclient1 # [    6.622502] systemd[1]: Starting Load Kernel Modules...[0m
[2mserver # [    6.504639] fuse: init (API version 7.34)[0m
[2mserver # [    6.507007] Linux agpgart interface v0.103[0m
[2mclient2 # [    6.575970] systemd[1]: Starting Remount Root and Kernel File Systems...[0m
[2mserver # [    6.514928] systemd[1]: Starting Journal Service...[0m
[2mclient1 # [    6.661757] systemd[1]: Starting Remount Root and Kernel File Systems...[0m
[2mclient2 # [    6.614240] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mserver # [    6.562132] systemd[1]: Starting Load Kernel Modules...[0m
[2mclient1 # [    6.708436] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mserver # [    6.604619] systemd[1]: Starting Remount Root and Kernel File Systems...[0m
[2mclient2 # [    6.708414] systemd[1]: Mounted Huge Pages File System.[0m
[2mserver # [    6.646728] systemd[1]: Starting Coldplug All udev Devices...[0m
[2mclient2 # [    6.730158] systemd[1]: Mounted POSIX Message Queue File System.[0m
[2mclient2 # [    6.738597] systemd[1]: Mounted Kernel Debug File System.[0m
[2mclient2 # [    6.745984] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mclient1 # [    6.818654] systemd[1]: Mounted Huge Pages File System.[0m
[2mclient2 # [    6.760237] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mclient1 # [    6.825132] systemd[1]: Mounted POSIX Message Queue File System.[0m
[2mclient2 # [    6.764939] audit: type=1130 audit(1658335526.078:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.768627] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mclient1 # [    6.832754] systemd[1]: Mounted Kernel Debug File System.[0m
[2mclient2 # [    6.776157] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mclient1 # [    6.835043] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mclient2 # [    6.779887] audit: type=1130 audit(1658335526.093:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.783455] systemd[1]: modprobe@drm.service: Deactivated successfully.[0m
[2mclient2 # [    6.784425] audit: type=1131 audit(1658335526.096:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.846380] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mclient1 # [    6.848241] audit: type=1130 audit(1658335526.173:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.853453] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mclient2 # [    6.794981] systemd[1]: Finished Load Kernel Module drm.[0m
[2mclient1 # [    6.859579] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mclient2 # [    6.799004] audit: type=1130 audit(1658335526.112:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.864201] audit: type=1130 audit(1658335526.189:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.867749] systemd[1]: modprobe@drm.service: Deactivated successfully.[0m
[2mclient2 # [    6.809355] systemd[1]: modprobe@fuse.service: Deactivated successfully.[0m
[2mclient2 # [    6.810665] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.[0m
[2mclient1 # [    6.868602] audit: type=1131 audit(1658335526.192:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.812795] audit: type=1131 audit(1658335526.112:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.878266] systemd[1]: Finished Load Kernel Module drm.[0m
[2mclient2 # [    6.820178] systemd[1]: Finished Load Kernel Module fuse.[0m
[2mclient1 # [    6.881432] audit: type=1130 audit(1658335526.206:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.884806] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.[0m
[2mclient2 # [    6.826853] audit: type=1130 audit(1658335526.137:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.888697] systemd[1]: modprobe@fuse.service: Deactivated successfully.[0m
[2mclient1 # [    6.890952] audit: type=1131 audit(1658335526.212:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.771964] systemd[1]: Mounted Huge Pages File System.[0m
[2mclient1 # [    6.899050] systemd[1]: Finished Load Kernel Module fuse.[0m
[2mclient2 # [    6.838940] audit: type=1131 audit(1658335526.137:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.774415] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.[0m
[2mclient1 # [    6.901318] audit: type=1130 audit(1658335526.226:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.788632] systemd[1]: Mounted POSIX Message Queue File System.[0m
[2mclient2 # [    6.857391] systemd[1]: Finished Remount Root and Kernel File Systems.[0m
[2mclient1 # [    6.915049] audit: type=1131 audit(1658335526.229:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.859828] audit: type=1130 audit(1658335526.172:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.796862] systemd[1]: Mounted Kernel Debug File System.[0m
[2mserver # [    6.803939] systemd[1]: Finished Create List of Static Device Nodes.[0m
[2mserver # [    6.811341] audit: type=1130 audit(1658335527.212:2): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=kmod-static-nodes comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.940350] systemd[1]: Finished Remount Root and Kernel File Systems.[0m
[2mserver # [    6.817170] systemd[1]: modprobe@configfs.service: Deactivated successfully.[0m
[2mclient1 # [    6.944656] audit: type=1130 audit(1658335526.269:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.828624] systemd[1]: Finished Load Kernel Module configfs.[0m
[2mserver # [    6.829655] bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.[0m
[2mserver # [    6.832564] audit: type=1130 audit(1658335527.234:3): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    6.963100] tun: Universal TUN/TAP device driver, 1.6[0m
[2mserver # [    6.837193] systemd[1]: modprobe@drm.service: Deactivated successfully.[0m
[2mserver # [    6.838129] audit: type=1131 audit(1658335527.238:4): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@configfs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.916200] tun: Universal TUN/TAP device driver, 1.6[0m
[2mserver # [    6.849788] systemd[1]: Finished Load Kernel Module drm.[0m
[2mclient2 # [    6.919071] audit: type=1334 audit(1658335526.232:10): prog-id=42 op=LOAD[0m
[2mserver # [    6.853341] audit: type=1130 audit(1658335527.254:5): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    6.926911] audit: type=1334 audit(1658335526.239:11): prog-id=43 op=LOAD[0m
[2mserver # [    6.862662] audit: type=1131 audit(1658335527.259:6): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@drm comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mserver # [    6.867891] systemd[1]: modprobe@fuse.service: Deactivated successfully.[0m
[2mserver # [    6.880944] systemd[1]: Finished Load Kernel Module fuse.[0m
[2mserver # [    6.882985] audit: type=1130 audit(1658335527.285:7): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    7.013038] audit: type=1334 audit(1658335526.338:10): prog-id=42 op=LOAD[0m
[2mclient1 # [    7.020697] audit: type=1334 audit(1658335526.345:11): prog-id=43 op=LOAD[0m
[2mserver # [    6.898371] audit: type=1131 audit(1658335527.288:8): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=modprobe@fuse comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient1 # [    7.028723] loop: module loaded[0m
[2mclient2 # [    6.972200] systemd[1]: Mounting FUSE Control File System...[0m
[2mclient1 # [    7.031050] systemd[1]: Mounting FUSE Control File System...[0m
[2mclient2 # [    6.983943] loop: module loaded[0m
[2mserver # [    6.930977] tun: Universal TUN/TAP device driver, 1.6[0m
[2mserver # [    6.934665] systemd[1]: Finished Remount Root and Kernel File Systems.[0m
[2mserver # [    6.940651] audit: type=1130 audit(1658335527.342:9): pid=1 uid=0 auid=4294967295 ses=4294967295 subj=kernel msg='unit=systemd-remount-fs comm="systemd" exe="/nix/store/izdlfk7lkywdgjiakqr9ak4d6z83cd9d-systemd-250.4/lib/systemd/systemd" hostname=? addr=? terminal=? res=success'[0m
[2mclient2 # [    7.019982] systemd[1]: Mounting Kernel Configuration File System...[0m
[2mclient1 # [    7.079737] systemd[1]: Mounting Kernel Configuration File System...[0m
[2mclient2 # [    7.054605] systemd[1]: Starting Load/Save Random Seed...[0m
[2mserver # [    6.997675] audit: type=1334 audit(1658335527.400:10): prog-id=42 op=LOAD[0m
[2mclient1 # [    7.126433] systemd[1]: Starting Load/Save Random Seed...[0m
[2mserver # [    7.007907] audit: type=1334 audit(1658335527.409:11): prog-id=43 op=LOAD[0m
[2mserver # [    7.009215] loop: module loaded[0m
[2mclient2 # [    7.094178] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mserver # [    7.031741] systemd[1]: Mounting FUSE Control File System...[0m
[2mclient1 # [    7.164330] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mclient1 # [    7.077312] systemd-modules-load[458]: Inserted module 'bridge'[0m
[2mclient2 # [    7.113623] systemd[1]: Finished Load Kernel Modules.[0m
[2mclient2 # [    7.121957] systemd[1]: Mounted FUSE Control File System.[0m
[2mclient1 # [    7.183057] systemd[1]: Started Journal Service.[0m
[2mclient2 # [    7.130311] systemd[1]: Mounted Kernel Configuration File System.[0m
[2mclient1 # [    7.097935] systemd-modules-load[458]: Inserted module 'macvlan'[0m
[2mserver # [    7.064895] systemd[1]: Mounting Kernel Configuration File System...[0m
[2mclient2 # [    7.140896] systemd[1]: Finished Load/Save Random Seed.[0m
[2mclient1 # [    7.107829] systemd-modules-load[458]: Inserted module 'tap'[0m
[2mclient1 # [    7.117799] systemd-modules-load[458]: Inserted module 'tun'[0m
[2mclient1 # [    7.125280] systemd-modules-load[458]: Inserted module 'loop'[0m
[2mclient1 # [    7.132999] systemd[1]: Finished Load Kernel Modules.[0m
[2mserver # [    7.103614] systemd[1]: Starting Load/Save Random Seed...[0m
[2mclient2 # [    7.173764] systemd[1]: Starting Firewall...[0m
[2mclient1 # [    7.143942] systemd[1]: Mounted FUSE Control File System.[0m
[2mclient1 # [    7.150839] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mclient1 # [    7.155178] systemd[1]: Mounted Kernel Configuration File System.[0m
[2mclient1 # [    7.168549] systemd[1]: Finished Load/Save Random Seed.[0m
[2mclient2 # [    7.203091] systemd[1]: Starting Apply Kernel Variables...[0m
[2mserver # [    7.139511] systemd[1]: Starting Create Static Device Nodes in /dev...[0m
[2mclient2 # [    7.214215] systemd[1]: Started Journal Service.[0m
[2mclient1 # [    7.207585] systemd[1]: Starting Firewall...[0m
[2mserver # [    7.174498] systemd[1]: Finished Load Kernel Modules.[0m
[2mclient2 # [    7.158216] systemd-modules-load[458]: Inserted module 'bridge'[0m
[2mclient1 # [    7.222011] systemd[1]: Starting Flush Journal to Persistent Storage...[0m
[2mserver # [    7.187482] systemd[1]: Mounted FUSE Control File System.[0m
[2mserver # [    7.196462] systemd[1]: Mounted Kernel Configuration File System.[0m
[2mclient2 # [    7.174452] systemd-modules-load[458]: Inserted module 'macvlan'[0m
[2mclient1 # [    7.325360] systemd-journald[457]: Received client request to flush runtime journal.[0m
[2mclient2 # [    7.192901] systemd-modules-load[458]: Inserted module 'tap'[0m
[2mserver # [    7.215559] systemd[1]: Finished Load/Save Random Seed.[0m
[2mserver # [    7.221837] systemd[1]: Started Journal Service.[0m
[2mclient2 # [    7.201626] systemd-modules-load[458]: Inserted module 'tun'[0m
[2mserver # [    7.144845] systemd-modules-load[458]: Inserted module 'bridge'[0m
[2mserver # [    7.154648] systemd-modules-load[458]: Inserted module 'macvlan'[0m
[2mserver # [    7.157925] systemd-modules-load[458]: Inserted module 'tap'[0m
[2mclient2 # [    7.225303] systemd-modules-load[458]: Inserted module 'loop'[0m
[2mserver # [    7.175779] systemd-modules-load[458]: Inserted module 'tun'[0m
[2mserver # [    7.185085] systemd-modules-load[458]: Inserted module 'loop'[0m
[2mclient2 # [    7.261003] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mclient2 # [    7.376319] systemd-journald[457]: Received client request to flush runtime journal.[0m
[2mserver # [    7.222010] systemd[1]: Finished Coldplug All udev Devices.[0m
[2mserver # [    7.342716] systemd-journald[457]: Received client request to flush runtime journal.[0m
[2mclient1 # [    7.426861] systemd[1]: Starting Apply Kernel Variables...[0m
[2mclient1 # [    7.444551] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mclient1 # [    7.456946] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mclient1 # [    7.467587] systemd[1]: Reached target Local File Systems.[0m
[2mclient1 # [    7.484604] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mclient1 # [    7.500512] systemd[1]: Finished Apply Kernel Variables.[0m
[2mclient1 # [    7.537274] systemd[1]: Finished Flush Journal to Persistent Storage.[0m
[2mclient1 # [    7.565774] systemd[1]: Starting Create Volatile Files and Directories...[0m
[2mclient1 # [    7.592000] systemd-udevd[484]: Network interface NamePolicy= disabled on kernel command line, ignoring.[0m
[2mclient1 # [    7.606986] systemd[1]: Finished Create Volatile Files and Directories.[0m
[2mclient1 # [    7.620812] systemd[1]: Starting Rebuild Journal Catalog...[0m
[2mserver # [    7.509252] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mclient1 # [    7.639763] systemd[1]: Starting Record System Boot/Shutdown in UTMP...[0m
[2mserver # [    7.531868] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mserver # [    7.541806] systemd[1]: Reached target Local File Systems.[0m
[2mclient1 # [    7.666811] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mclient2 # [    7.607726] systemd[1]: Finished Create Static Device Nodes in /dev.[0m
[2mserver # [    7.556016] systemd[1]: Starting Firewall...[0m
[2mclient2 # [    7.627560] systemd[1]: Reached target Preparation for Local File Systems.[0m
[2mclient1 # [    7.686074] systemd[1]: Finished Record System Boot/Shutdown in UTMP.[0m
[2mclient1 # [    7.696410] systemd[1]: Finished Rebuild Journal Catalog.[0m
[2mclient2 # [    7.641723] systemd[1]: Reached target Local File Systems.[0m
[2mserver # [    7.577948] systemd[1]: Starting Flush Journal to Persistent Storage...[0m
[2mclient1 # [    7.710555] systemd[1]: Starting Update is Completed...[0m
[2mclient2 # [    7.669653] systemd[1]: Starting Flush Journal to Persistent Storage...[0m
[2mclient2 # [    7.686970] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mserver # [    7.619976] systemd[1]: Starting Apply Kernel Variables...[0m
[2mclient1 # [    7.753584] systemd[1]: Finished Update is Completed.[0m
[2mclient2 # [    7.711293] systemd[1]: Finished Apply Kernel Variables.[0m
[2mserver # [    7.638865] systemd[1]: Starting Rule-based Manager for Device Events and Files...[0m
[2mserver # [    7.667716] systemd[1]: Finished Apply Kernel Variables.[0m
[2mclient2 # [    7.762750] systemd-udevd[485]: Network interface NamePolicy= disabled on kernel command line, ignoring.[0m
[2mserver # [    7.695570] systemd[1]: Finished Flush Journal to Persistent Storage.[0m
[2mserver # [    7.711115] systemd-udevd[482]: Network interface NamePolicy= disabled on kernel command line, ignoring.[0m
[2mclient2 # [    7.808108] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mserver # [    7.749546] systemd[1]: Starting Create Volatile Files and Directories...[0m
[2mclient2 # [    7.831416] systemd[1]: Finished Flush Journal to Persistent Storage.[0m
[2mserver # [    7.771817] systemd[1]: Finished Create Volatile Files and Directories.[0m
[2mclient2 # [    7.855915] systemd[1]: Starting Create Volatile Files and Directories...[0m
[2mserver # [    7.790194] systemd[1]: Starting Rebuild Journal Catalog...[0m
[2mserver # [    7.803594] systemd[1]: Starting Record System Boot/Shutdown in UTMP...[0m
[2mclient2 # [    7.881109] systemd[1]: Finished Create Volatile Files and Directories.[0m
[2mserver # [    7.814599] systemd[1]: Started Rule-based Manager for Device Events and Files.[0m
[2mserver # [    7.823588] systemd[1]: Finished Record System Boot/Shutdown in UTMP.[0m
[2mclient2 # [    7.896338] systemd[1]: Starting Rebuild Journal Catalog...[0m
[2mserver # [    7.829136] systemd[1]: Finished Rebuild Journal Catalog.[0m
[2mclient2 # [    7.902751] systemd[1]: Starting Record System Boot/Shutdown in UTMP...[0m
[2mclient2 # [    7.909422] systemd[1]: Finished Record System Boot/Shutdown in UTMP.[0m
[2mclient2 # [    7.922742] systemd[1]: Finished Rebuild Journal Catalog.[0m
[2mserver # [    7.864139] systemd[1]: Starting Update is Completed...[0m
[2mclient2 # [    7.935973] systemd[1]: Starting Update is Completed...[0m
[2mclient2 # [    7.940230] systemd[1]: Finished Update is Completed.[0m
[2mserver # [    7.888882] systemd[1]: Finished Update is Completed.[0m
[2mclient1 # [    8.345684] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3[0m
[2mclient1 # [    8.354288] ACPI: button: Power Button [PWRF][0m
[2mserver # [    8.367871] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3[0m
[2mserver # [    8.374467] ACPI: button: Power Button [PWRF][0m
[2mclient2 # [    8.505901] input: Power Button as /devices/LNXSYSTM:00/LNXPWRBN:00/input/input3[0m
[2mclient2 # [    8.519002] ACPI: button: Power Button [PWRF][0m
[2mclient1 # [    8.655964] Floppy drive(s): fd0 is 2.88M AMI BIOS[0m
[2mclient1 # [    8.659201] parport_pc 00:03: reported by Plug and Play ACPI[0m
[2mclient1 # [    8.665442] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)][0m
[2mclient1 # [    8.673113] FDC 0 is a S82078B[0m
[2mserver # [    8.560963] Floppy drive(s): fd0 is 2.88M AMI BIOS[0m
[2mserver # [    8.580360] FDC 0 is a S82078B[0m
[2mserver # [    8.607772] parport_pc 00:03: reported by Plug and Play ACPI[0m
[2mserver # [    8.612602] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)][0m
[2mclient2 # [    8.749294] Floppy drive(s): fd0 is 2.88M AMI BIOS[0m
[2mclient1 # [    8.720774] bmvb5lz39f3hf5gn0g3w0rz6py3786d9-mount-pstore.sh[463]: Persistent Storage backend was not registered in time.[0m
[2mclient2 # [    8.767380] FDC 0 is a S82078B[0m
[2mclient1 # [    8.734972] systemd[1]: Finished mount-pstore.service.[0m
[2mclient1 # [    8.744429] systemd[1]: Platform Persistent Storage Archival was skipped because of a failed condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).[0m
[2mclient2 # [    8.782531] parport_pc 00:03: reported by Plug and Play ACPI[0m
[2mclient2 # [    8.789277] parport0: PC-style at 0x378, irq 7 [PCSPP(,...)][0m
[2mclient1 # [    8.754857] systemd[1]: Reached target System Initialization.[0m
[2mclient1 # [    8.763729] systemd[1]: Started logrotate.timer.[0m
[2mclient1 # [    8.770530] systemd[1]: Started Daily Cleanup of Temporary Directories.[0m
[2mclient2 # [    8.719489] bmvb5lz39f3hf5gn0g3w0rz6py3786d9-mount-pstore.sh[462]: Persistent Storage backend was not registered in time.[0m
[2mclient1 # [    8.785303] systemd[1]: Reached target Timer Units.[0m
[2mclient2 # [    8.731039] systemd[1]: Finished mount-pstore.service.[0m
[2mclient2 # [    8.743822] systemd[1]: Platform Persistent Storage Archival was skipped because of a failed condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).[0m
[2mclient1 # [    8.806713] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mclient2 # [    8.758541] systemd[1]: Reached target System Initialization.[0m
[2mclient2 # [    8.766596] systemd[1]: Started logrotate.timer.[0m
[2mclient1 # [    8.834345] systemd[1]: Listening on Nix Daemon Socket.[0m
[2mclient2 # [    8.779032] systemd[1]: Started Daily Cleanup of Temporary Directories.[0m
[2mclient2 # [    8.792957] systemd[1]: Reached target Timer Units.[0m
[2mclient1 # [    8.863010] 30gh1i15a23n2n91xx6hw4rys60g2i0g-audit-disable[605]: No rules[0m
[2mclient2 # [    8.809639] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mclient1 # [    8.898518] dhcpcd[606]: dhcpcd-9.4.1 starting[0m
[2mclient2 # [    8.844585] systemd[1]: Listening on Nix Daemon Socket.[0m
[2mclient1 # [    8.911925] systemd[1]: Reached target Socket Units.[0m
[2mclient2 # [    8.859033] 30gh1i15a23n2n91xx6hw4rys60g2i0g-audit-disable[604]: No rules[0m
[2mclient1 # [    8.926512] dhcpcd[616]: dev: loaded udev[0m
[2mserver # [    8.803486] bmvb5lz39f3hf5gn0g3w0rz6py3786d9-mount-pstore.sh[463]: Persistent Storage backend was not registered in time.[0m
[2mclient1 # [    8.947403] systemd[1]: Reached target Basic System.[0m
[2mserver # [    8.822764] systemd[1]: Finished mount-pstore.service.[0m
[2mclient2 # [    8.893902] dhcpcd[605]: dhcpcd-9.4.1 starting[0m
[2mclient1 # [    9.052668] 8021q: 802.1Q VLAN Support v1.8[0m
[2mclient2 # [    8.905046] systemd[1]: Reached target Socket Units.[0m
[2mserver # [    8.832925] systemd[1]: Platform Persistent Storage Archival was skipped because of a failed condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).[0m
[2mserver # [    8.847868] systemd[1]: Reached target System Initialization.[0m
[2mclient1 # [    8.970836] logrotate[619]: WARNING: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.[0m
[2mserver # [    8.857292] systemd[1]: Started logrotate.timer.[0m
[2mclient2 # [    8.930522] dhcpcd[615]: dev: loaded udev[0m
[2mclient1 # [    8.988473] logrotate[619]: reading config file /nix/store/llz15hlxlh42sl32klggj38dxwxv7l13-logrotate.conf[0m
[2mserver # [    8.964181] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0[0m
[2mclient2 # [    8.939078] systemd[1]: Reached target Basic System.[0m
[2mclient2 # [    9.036061] 8021q: 802.1Q VLAN Support v1.8[0m
[2mclient1 # [    9.007439] logrotate[619]: warning: 'monthly' overrides previously specified 'weekly'[0m
[2mserver # [    8.880959] systemd[1]: Started Daily Cleanup of Temporary Directories.[0m
[2mclient1 # [    9.017076] logrotate[619]: Reading state from file: /var/lib/logrotate.status[0m
[2mclient2 # [    8.960114] logrotate[618]: WARNING: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.[0m
[2mserver # [    8.902675] systemd[1]: Reached target Timer Units.[0m
[2mclient2 # [    8.978729] logrotate[618]: reading config file /nix/store/llz15hlxlh42sl32klggj38dxwxv7l13-logrotate.conf[0m
[2mclient1 # [    9.038633] logrotate[619]: state file /var/lib/logrotate.status does not exist[0m
[2mclient2 # [    8.993673] logrotate[618]: warning: 'monthly' overrides previously specified 'weekly'[0m
[2mclient1 # [    9.057529] logrotate[619]: Allocating hash table for state file, size 64 entries[0m
[2mclient2 # [    9.012058] logrotate[618]: Reading state from file: /var/lib/logrotate.status[0m
[2mclient1 # [    9.076650] logrotate[619]: Handling 2 logs[0m
[2mserver # [    8.959045] systemd[1]: Listening on D-Bus System Message Bus Socket.[0m
[2mclient1 # [    9.090601] logrotate[619]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)[0m
[2mclient2 # [    9.037032] logrotate[618]: state file /var/lib/logrotate.status does not exist[0m
[2mclient1 # [    9.103532] logrotate[619]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mclient1 # [    9.116920] logrotate[619]: considering log /var/log/btmp[0m
[2mserver # [    8.987495] 30gh1i15a23n2n91xx6hw4rys60g2i0g-audit-disable[604]: No rules[0m
[2mclient2 # [    9.062089] logrotate[618]: Allocating hash table for state file, size 64 entries[0m
[2mclient1 # [    9.127719] logrotate[619]: Creating new state[0m
[2mclient2 # [    9.081764] logrotate[618]: Handling 2 logs[0m
[2mserver # [    9.012478] dhcpcd[605]: dhcpcd-9.4.1 starting[0m
[2mclient2 # [    9.088050] logrotate[618]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)[0m
[2mclient1 # [    9.143459] logrotate[619]:   Now: 2022-07-20 16:45[0m
[2mserver # [    9.027123] systemd[1]: Listening on Nix Daemon Socket.[0m
[2mclient2 # [    9.096918] logrotate[618]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mclient1 # [    9.157689] logrotate[619]:   Last rotated at 2022-07-20 16:00[0m
[2mclient2 # [    9.110466] logrotate[618]: considering log /var/log/btmp[0m
[2mclient1 # [    9.173433] logrotate[619]:   log does not need rotating (log has already been rotated)[0m
[2mserver # [    9.047142] dhcpcd[616]: dev: loaded udev[0m
[2mclient2 # [    9.119688] logrotate[618]: Creating new state[0m
[2mclient1 # [    9.182530] logrotate[619]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)[0m
[2mserver # [    9.062240] systemd[1]: Reached target Socket Units.[0m
[2mclient2 # [    9.135735] logrotate[618]:   Now: 2022-07-20 16:45[0m
[2mclient1 # [    9.193463] logrotate[619]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mclient2 # [    9.141128] logrotate[618]:   Last rotated at 2022-07-20 16:00[0m
[2mclient1 # [    9.203461] logrotate[619]: considering log /var/log/wtmp[0m
[2mserver # [    9.076152] logrotate[613]: WARNING: logrotate in debug mode does nothing except printing debug messages!  Consider using verbose mode (-v) instead if this is not what you want.[0m
[2mclient2 # [    9.151664] logrotate[618]:   log does not need rotating (log has already been rotated)[0m
[2mclient1 # [    9.217690] logrotate[619]: Creating new state[0m
[2mclient1 # [    9.227406] logrotate[619]:   Now: 2022-07-20 16:45[0m
[2mserver # [    9.093442] logrotate[613]: reading config file /nix/store/bw2aqmn6w80rbyjn8rbjqq6lmz2vn3sg-logrotate.conf[0m
[2mclient1 # [    9.233315] logrotate[619]:   Last rotated at 2022-07-20 16:00[0m
[2mserver # [    9.198020] 8021q: 802.1Q VLAN Support v1.8[0m
[2mclient2 # [    9.171380] logrotate[618]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)[0m
[2mclient1 # [    9.236523] logrotate[619]:   log does not need rotating (log has already been rotated)[0m
[2mserver # [    9.116791] logrotate[613]: warning: 'monthly' overrides previously specified 'weekly'[0m
[2mclient2 # [    9.182001] logrotate[618]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mclient1 # [    9.252616] systemd[1]: Starting Kernel Auditing...[0m
[2mclient2 # [    9.200968] logrotate[618]: considering log /var/log/wtmp[0m
[2mserver # [    9.129740] logrotate[613]: Reading state from file: /var/lib/logrotate.status[0m
[2mclient1 # [    9.265610] nscd[629]: 629 monitoring file `/etc/passwd` (1)[0m
[2mclient2 # [    9.210811] logrotate[618]: Creating new state[0m
[2mclient2 # [    9.225435] logrotate[618]:   Now: 2022-07-20 16:45[0m
[2mserver # [    9.151797] logrotate[613]: state file /var/lib/logrotate.status does not exist[0m
[2mclient1 # [    9.284984] systemd[1]: Starting DHCP Client...[0m
[2mclient2 # [    9.233694] logrotate[618]:   Last rotated at 2022-07-20 16:00[0m
[2mclient1 # [    9.294690] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mserver # [    9.165935] logrotate[613]: Allocating hash table for state file, size 64 entries[0m
[2mserver # [    9.175989] logrotate[613]: Handling 3 logs[0m
[2mclient2 # [    9.244470] logrotate[618]:   log does not need rotating (log has already been rotated)[0m
[2mclient1 # [    9.308787] systemd[1]: Starting Logrotate configuration check...[0m
[2mclient2 # [    9.263069] systemd[1]: Starting Kernel Auditing...[0m
[2mserver # [    9.194181] logrotate[613]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)[0m
[2mclient1 # [    9.328424] nscd[629]: 629 monitoring file `/etc/group` (3)[0m
[2mclient2 # [    9.273984] nscd[626]: 626 monitoring file `/etc/passwd` (1)[0m
[2mserver # [    9.207597] logrotate[613]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mclient1 # [    9.342463] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mclient2 # [    9.287666] systemd[1]: Starting DHCP Client...[0m
[2mclient1 # [    9.351360] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.296473] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mserver # [    9.222294] logrotate[613]: considering log /var/log/btmp[0m
[2mclient1 # [    9.356526] systemd[1]: Started Reset console on configuration changes.[0m
[2mclient2 # [    9.305425] systemd[1]: Starting Logrotate configuration check...[0m
[2mserver # [    9.231961] logrotate[613]: Creating new state[0m
[2mclient1 # [    9.362787] nscd[629]: 629 monitoring file `/etc/hosts` (4)[0m
[2mclient2 # [    9.311580] nscd[626]: 626 monitoring file `/etc/group` (3)[0m
[2mclient1 # [    9.372982] systemd[1]: Starting resolvconf update...[0m
[2mserver # [    9.244462] logrotate[613]:   Now: 2022-07-20 16:45[0m
[2mserver # [    9.256600] logrotate[613]:   Last rotated at 2022-07-20 16:00[0m
[2mclient2 # [    9.326122] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mclient2 # [    9.333760] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.393810] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mserver # [    9.269616] logrotate[613]:   log does not need rotating (log has already been rotated)[0m
[2mclient1 # [    9.407780] systemd[1]: Finished Kernel Auditing.[0m
[2mserver # [    9.279753] logrotate[613]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)[0m
[2mclient2 # [    9.360378] systemd[1]: Started Reset console on configuration changes.[0m
[2mclient1 # [    9.417346] nscd[629]: 629 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory[0m
[2mserver # [    9.288679] logrotate[613]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed[0m
[2mserver # [    9.299925] logrotate[613]: considering log /var/log/wtmp[0m
[2mclient2 # [    9.374995] nscd[626]: 626 monitoring file `/etc/hosts` (4)[0m
[2mclient1 # [    9.426938] systemd[1]: Finished Logrotate configuration check.[0m
[2mserver # [    9.310611] logrotate[613]: Creating new state[0m
[2mclient1 # [    9.436812] nscd[629]: 629 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory[0m
[2mclient1 # [    9.448694] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [    9.325652] logrotate[613]:   Now: 2022-07-20 16:45[0m
[2mclient2 # [    9.386303] systemd[1]: Starting resolvconf update...[0m
[2mclient1 # [    9.458015] nscd[629]: 629 monitoring file `/etc/services` (5)[0m
[2mclient2 # [    9.402813] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mserver # [    9.330908] logrotate[613]:   Last rotated at 2022-07-20 16:00[0m
[2mclient1 # [    9.468803] systemd[1]: Reached target Host and Network Name Lookups.[    9.560472] cfg80211: Loading compiled-in X.509 certificates for regulatory database[0m
[2mclient2 # [    9.411057] systemd[1]: Finished Kernel Auditing.[0m
[2mclient1 # [    9.561716] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0[0m
[2mserver # [    9.339978] logrotate[613]:   log does not need rotating (log has already been rotated)[0m
[2mclient1 # [0m
[2mserver # [    9.353471] logrotate[613]: rotating pattern: "/var/log/nginx/*.log"  weekly (26 rotations)[0m
[2mclient1 # [    9.485482] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.423706] nscd[626]: 626 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory[0m
[2mserver # [    9.360644] logrotate[613]: empty log files are not rotated, old logs are removed[0m
[2mclient2 # [    9.438465] systemd[1]: Finished Logrotate configuration check.[0m
[2mserver # [    9.367838] logrotate[613]: switching euid from 0 to 60 and egid from 0 to 60 (pid 613)[0m
[2mclient1 # [    9.494640] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mclient2 # [    9.445125] nscd[626]: 626 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory[0m
[2mserver # [    9.379702] logrotate[613]: considering log /var/log/nginx/*.log[0m
[2mclient1 # [    9.513982] nscd[629]: 629 monitoring file `/etc/netgroup` (6)[0m
[2mserver # [    9.390033] logrotate[613]:   log /var/log/nginx/*.log does not exist -- skipping[0m
[2mclient2 # [    9.460928] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [    9.399593] logrotate[613]: Creating new state[0m
[2mclient2 # [    9.561185] cfg80211: Loading compiled-in X.509 certificates for regulatory database[0m
[2mclient1 # [    9.526174] systemd[1]: Starting User Login Management...[0m
[2mclient2 # [    9.470124] nscd[626]: 626 monitoring file `/etc/services` (5)[0m
[2mclient1 # [    9.533939] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mserver # [    9.404743] logrotate[613]: switching euid from 60 to 0 and egid from 60 to 0 (pid 613)[0m
[2mclient2 # [    9.481852] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mclient1 # [    9.546617] systemd-udevd[569]: Using default interface naming scheme 'v250'.[0m
[2mserver # [    9.430943] systemd[1]: Reached target Basic System.[0m
[2mclient1 # [    9.554060] nscd[629]: 629 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient2 # [    9.500357] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.508001] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mclient1 # [    9.571483] systemd[1]: Finished Firewall.[0m
[2mserver # [    9.449711] nscd[625]: 625 monitoring file `/etc/passwd` (1)[0m
[2mclient1 # [    9.580690] nscd[629]: 629 monitoring directory `/etc` (2)[    9.673162] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'[0m
[2mclient1 # [0m
[2mclient2 # [    9.524047] nscd[626]: 626 monitoring file `/etc/netgroup` (6)[0m
[2mclient1 # [    9.676885] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2[0m
[2mclient1 # [    9.677980] cfg80211: failed to load regulatory.db[0m
[2mserver # [    9.462830] systemd[1]: Starting Kernel Auditing...[0m
[2mclient2 # [    9.533774] systemd[1]: Starting User Login Management...[0m
[2mclient1 # [    9.601806] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mclient2 # [    9.545094] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.559023] systemd[1]: Finished Firewall.[0m
[2mserver # [    9.493872] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.657380] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'[0m
[2mclient1 # [    9.625594] nscd[629]: 629 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient2 # [    9.661112] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2[0m
[2mclient2 # [    9.662197] cfg80211: failed to load regulatory.db[0m
[2mclient2 # [    9.576113] nscd[626]: 626 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient1 # [    9.640916] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient1 # [    9.651795] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.593650] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mserver # [    9.518967] systemd[1]: Starting DHCP Client...[0m
[2mclient1 # [    9.662572] systemd[1]: Stopped Name Service Cache Daemon.[0m
[2mclient2 # [    9.602128] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mclient1 # [    9.672926] nscd[629]: 629 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [    9.544048] nscd[625]: 625 monitoring file `/etc/group` (3)[0m
[2mclient2 # [    9.623094] nscd[626]: 626 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient1 # [    9.683095] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.640720] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mserver # [    9.573926] systemd[1]: Starting Logrotate configuration check...[0m
[2mclient1 # [    9.707545] nscd[629]: 629 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [    9.677865] cfg80211: Loading compiled-in X.509 certificates for regulatory database[0m
[2mclient1 # [    9.716991] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.661542] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.729824] systemd-logind[654]: New seat seat0.[0m
[2mserver # [    9.594666] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.672008] systemd[1]: Stopped Name Service Cache Daemon.[0m
[2mclient1 # [    9.733818] nscd[629]: 629 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [    9.615184] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mclient1 # [    9.753890] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mclient2 # [    9.690692] nscd[626]: 626 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient1 # [    9.761282] nscd[629]: 629 monitoring directory `/etc` (2)[0m
[2mserver # [    9.631114] nscd[625]: 625 monitoring file `/etc/hosts` (4)[0m
[2mclient1 # [    9.763440] systemd[1]: Finished resolvconf update.[0m
[2mclient2 # [    9.709724] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.765672] systemd[1]: Reached target Preparation for Network.[0m
[2mclient2 # [    9.720080] nscd[626]: 626 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [    9.650765] systemd[1]: Started Reset console on configuration changes.[0m
[2mclient1 # [    9.783776] systemd[1]: Reached target All Network Interfaces (deprecated).[0m
[2mclient2 # [    9.739914] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.803980] systemd[1]: Starting D-Bus System Message Bus...[0m
[2mserver # [    9.667666] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.754402] systemd-logind[645]: New seat seat0.[0m
[2mclient1 # [    9.813912] nscd[699]: 699 monitoring file `/etc/passwd` (1)[0m
[2mserver # [    9.692606] systemd[1]: Starting resolvconf update...[0m
[2mclient1 # [    9.821242] systemd[1]: Started Name Service Cache Daemon.[0m
[2mclient2 # [    9.764602] nscd[626]: 626 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient1 # [    9.824798] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.924508] 8021q: adding VLAN 0 to HW filter on device eth0[0m
[2mclient2 # [    9.777380] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mserver # [    9.713032] nscd[625]: 625 disabled inotify-based monitoring for file `/etc/resolv.conf': No such file or directory[0m
[2mclient1 # [    9.842471] nscd[699]: 699 monitoring file `/etc/group` (3)[0m
[2mclient1 # [    9.851469] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.861092] nscd[699]: 699 monitoring file `/etc/hosts` (4)[0m
[2mserver # [    9.733936] systemd[1]: Finished Kernel Auditing.[0m
[2mclient1 # [    9.866720] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.808905] nscd[626]: 626 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.873379] nscd[699]: 699 monitoring file `/etc/resolv.conf` (5)[0m
[2mclient2 # [    9.824594] nscd[694]: 694 monitoring file `/etc/passwd` (1)[0m
[2mclient1 # [    9.882318] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mserver # [    9.748511] nscd[625]: 625 stat failed for file `/etc/resolv.conf'; will try again later: No such file or directory[0m
[2mserver # [    9.847886] cfg80211: Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'[0m
[2mclient1 # [    9.887884] nscd[699]: 699 monitoring file `/etc/services` (6)[0m
[2mserver # [    9.852407] platform regulatory.0: Direct firmware load for regulatory.db failed with error -2[0m
[2mserver # [    9.853676] cfg80211: failed to load regulatory.db[0m
[2mclient1 # [    9.891966] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.896193] nscd[699]: 699 monitoring file `/etc/netgroup` (7)[0m
[2mclient2 # [    9.838494] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.903044] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mserver # [    9.778732] systemd[1]: Finished Logrotate configuration check.[0m
[2mclient2 # [    9.847671] systemd[1]: Starting D-Bus System Message Bus...[0m
[2mclient1 # [    9.908350] nscd[699]: 699 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [    9.915841] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient2 # [    9.860932] nscd[694]: 694 monitoring file `/etc/group` (3)[0m
[2mclient1 # [    9.920856] nscd[699]: 699 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [    9.925681] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mserver # [    9.798046] nscd[625]: 625 monitoring file `/etc/services` (5)[0m
[2mclient2 # [    9.875013] systemd[1]: Finished resolvconf update.[0m
[2mclient1 # [    9.933799] nscd[699]: 699 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [    9.941640] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mserver # [    9.816124] systemd-udevd[510]: Using default interface naming scheme 'v250'.[0m
[2mclient1 # [    9.949970] nscd[699]: 699 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [    9.895054] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.962757] dbus-daemon[698]: dbus[698]: Unknown username "systemd-timesync" in message bus configuration file[0m
[2mclient2 # [    9.911046] nscd[694]: 694 monitoring file `/etc/hosts` (4)[   10.002236] 8021q: adding VLAN 0 to HW filter on device eth0[0m
[2mclient2 # [0m
[2mserver # [    9.835966] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.974584] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mclient1 # [    9.980560] nscd[699]: 699 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [    9.927705] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [    9.855648] systemd[1]: Started Name Service Cache Daemon.[0m
[2mclient1 # [    9.986681] nscd[699]: 699 monitoring directory `/etc` (2)[0m
[2mserver # [    9.863122] nscd[625]: 625 monitoring file `/etc/netgroup` (6)[0m
[2mclient1 # [    9.996770] dhcpcd[616]: eth0: waiting for carrier[0m
[2mclient2 # [    9.941301] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.003050] dhcpcd[616]: eth0: carrier acquired[0m
[2mclient1 # [   10.010001] dhcpcd[616]: DUID 00:01:00:01:2a:6a:ed:a9:52:54:00:12:34:56[0m
[2mserver # [    9.879107] systemd[1]: Reached target Host and Network Name Lookups.[0m
[2mclient2 # [    9.955693] systemd[1]: Reached target Preparation for Network.[0m
[2mclient1 # [   10.017528] dhcpcd[616]: eth0: IAID 00:12:34:56[0m
[2mclient1 # [   10.022869] dhcpcd[616]: eth0: adding address fe80::5054:ff:fe12:3456[0m
[2mclient2 # [    9.969032] nscd[694]: 694 monitoring file `/etc/resolv.conf` (5)[0m
[2mserver # [    9.901129] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.033282] dhcpcd[616]: eth0: soliciting a DHCP lease[0m
[2mclient2 # [    9.977458] systemd[1]: Reached target All Network Interfaces (deprecated).[0m
[2mserver # [   10.002452] mousedev: PS/2 mouse device common for all mice[0m
[2mclient2 # [    9.984038] dbus-daemon[693]: dbus[693]: Unknown username "systemd-timesync" in message bus configuration file[0m
[2mclient1 # [   10.042358] dbus-daemon[698]: [system] Successfully activated service 'org.freedesktop.systemd1'[0m
[2mserver # [    9.915686] systemd[1]: Reached target User and Group Name Lookups.[0m
[2mclient1 # [   10.045002] systemd[1]: Started D-Bus System Message Bus.[0m
[2mclient2 # [    9.990107] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.049479] systemd[1]: Started User Login Management.[0m
[2mclient2 # [    9.995391] nscd[694]: 694 monitoring file `/etc/services` (6)[0m
[2mclient2 # [   10.001432] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.062394] systemd-udevd[566]: Using default interface naming scheme 'v250'.[0m
[2mclient2 # [   10.006117] nscd[694]: 694 monitoring file `/etc/netgroup` (7)[0m
[2mclient2 # [   10.011796] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.165802] NET: Registered PF_PACKET protocol family[0m
[2mclient2 # [   10.016590] nscd[694]: 694 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [    9.940002] nscd[625]: 625 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient2 # [   10.024484] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.089980] dhcpcd[616]: eth0: offered 10.0.2.15 from 10.0.2.2[0m
[2mclient2 # [   10.032455] nscd[694]: 694 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.095480] dhcpcd[616]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mclient1 # [   10.099830] dhcpcd[616]: eth0: adding route to 10.0.2.0/24[0m
[2mclient2 # [   10.040457] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.100971] dhcpcd[616]: eth0: adding default route via 10.0.2.2[0m
[2mserver # [    9.962990] systemd[1]: Starting User Login Management...[0m
[2mclient2 # [   10.053134] nscd[694]: 694 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [    9.984872] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [   10.062455] nscd[694]: 694 monitoring directory `/etc` (2)[   10.152539] piix4_smbus 0000:00:01.3: SMBus Host Controller at 0x700, revision 0[0m
[2mclient2 # [0m
[2mserver # [   10.000681] systemd[1]: Finished Firewall.[0m
[2mclient2 # [   10.081314] systemd-udevd[510]: Using default interface naming scheme 'v250'.[0m
[2mserver # [   10.009551] nscd[625]: 625 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mclient2 # [   10.083947] nscd[694]: 694 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   10.088743] systemd[1]: Started D-Bus System Message Bus.[0m
[2mclient2 # [   10.090499] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mclient2 # [   10.092380] systemd[1]: Started User Login Management.[0m
[2mclient2 # [   10.094585] nscd[694]: 694 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   10.097087] nscd[694]: 694 monitoring directory `/etc` (2)[0m
[2mserver # [   10.023953] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mclient2 # [   10.099315] dhcpcd[615]: eth0: waiting for carrier[0m
[2mclient2 # [   10.100071] dhcpcd[615]: eth0: carrier acquired[0m
[2mclient2 # [   10.103143] dhcpcd[615]: DUID 00:01:00:01:2a:6a:ed:a9:52:54:00:12:34:56[0m
[2mclient2 # [   10.106459] dhcpcd[615]: eth0: IAID 00:12:34:56[0m
[2mserver # [   10.035453] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [   10.108681] dhcpcd[615]: eth0: adding address fe80::5054:ff:fe12:3456[0m
[2mclient2 # [   10.115041] dbus-daemon[693]: [system] Successfully activated service 'org.freedesktop.systemd1'[0m
[2mserver # [   10.049803] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient1 # [   10.277502] mousedev: PS/2 mouse device common for all mice[0m
[2mserver # [   10.064706] nscd[625]: 625 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [   10.074932] systemd[1]: Stopped Name Service Cache Daemon.[   10.167816] 8021q: adding VLAN 0 to HW filter on device eth0[0m
[2mserver # [0m
[2mserver # [   10.090944] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mserver # [   10.099008] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mserver # [   10.113694] nscd[625]: 625 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [   10.117656] systemd[1]: Finished resolvconf update.[0m
[2mclient1 # [   10.336286] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4[0m
[2mserver # [   10.121076] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [   10.289321] mousedev: PS/2 mouse device common for all mice[0m
[2mserver # [   10.129323] systemd[1]: Reached target Preparation for Network.[0m
[2mserver # [   10.140838] nscd[625]: 625 monitoring file `/etc/nsswitch.conf` (7)[0m
[2mserver # [   10.144956] systemd[1]: Reached target All Network Interfaces (deprecated).[0m
[2mserver # [   10.151211] nscd[625]: 625 monitoring directory `/etc` (2)[0m
[2mclient2 # [   10.225045] systemd-udevd[587]: Using default interface naming scheme 'v250'.[0m
[2mclient1 # [   10.284426] nscd[699]: 699 monitored file `/etc/resolv.conf` was written to[0m
[2mserver # [   10.157529] systemd-logind[655]: New seat seat0.[0m
[2mserver # [   10.165970] nscd[701]: 701 monitoring file `/etc/passwd` (1)[0m
[2mserver # [   10.173507] systemd[1]: Starting D-Bus System Message Bus...[0m
[2mserver # [   10.187534] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.194594] systemd-udevd[536]: Using default interface naming scheme 'v250'.[0m
[2mserver # [   10.201024] dbus-daemon[702]: dbus[702]: Unknown username "systemd-timesync" in message bus configuration file[0m
[2mclient1 # [   10.333670] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mserver # [   10.208646] nscd[701]: 701 monitoring file `/etc/group` (3)[0m
[2mclient1 # [   10.340500] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient1 # [   10.342371] systemd[1]: Stopped Name Service Cache Daemon.[0m
[2mserver # [   10.213040] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [   10.223723] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.228665] nscd[701]: 701 monitoring file `/etc/hosts` (4)[0m
[2mclient2 # [   10.301709] dhcpcd[615]: eth0: soliciting an IPv6 router[0m
[2mserver # [   10.233929] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.237674] nscd[701]: 701 monitoring file `/etc/resolv.conf` (5)[0m
[2mclient2 # [   10.400672] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4[0m
[2mserver # [   10.242452] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.250743] nscd[701]: 701 monitoring file `/etc/services` (6)[0m
[2mserver # [   10.257814] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.264486] nscd[701]: 701 monitoring file `/etc/netgroup` (7)[0m
[2mserver # [   10.268966] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.401794] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mserver # [   10.274827] nscd[701]: 701 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   10.286686] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.295552] nscd[701]: 701 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   10.298687] systemd[1]: Started D-Bus System Message Bus.[0m
[2mserver # [   10.301823] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.303754] systemd[1]: Started User Login Management.[0m
[2mserver # [   10.307013] nscd[701]: 701 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.435726] nscd[768]: 768 monitoring file `/etc/passwd` (1)[0m
[2mserver # [   10.307960] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.309666] nscd[701]: 701 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.437036] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mserver # [   10.312039] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.441427] nscd[768]: 768 monitoring file `/etc/group` (3)[0m
[2mserver # [   10.316009] nscd[701]: 701 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   10.318210] nscd[701]: 701 monitoring directory `/etc` (2)[0m
[2mserver # [   10.321809] dhcpcd[616]: eth0: waiting for carrier[0m
[2mclient1 # [   10.448669] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mserver # [   10.323774] dhcpcd[616]: eth0: carrier acquired[0m
[2mserver # [   10.325598] dhcpcd[616]: DUID 00:01:00:01:2a:6a:ed:aa:52:54:00:12:34:56[0m
[2mserver # [   10.327648] dhcpcd[616]: eth0: IAID 00:12:34:56[0m
[2mserver # [   10.328389] dhcpcd[616]: eth0: adding address fe80::5054:ff:fe12:3456[0m
[2mserver # [   10.331776] dbus-daemon[702]: [system] Successfully activated service 'org.freedesktop.systemd1'[0m
[2mclient1 # [   10.459842] nscd[768]: 768 monitoring file `/etc/hosts` (4)[0m
[2mserver # [   10.333118] dhcpcd[616]: eth0: soliciting an IPv6 router[0m
[2mclient1 # [   10.464232] systemd[1]: Started Name Service Cache Daemon.[0m
[2mclient1 # [   10.471393] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.476460] nscd[768]: 768 monitoring file `/etc/resolv.conf` (5)[0m
[2mclient1 # [   10.486978] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.489569] nscd[768]: 768 monitoring file `/etc/services` (6)[0m
[2mclient1 # [   10.495597] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.502613] dhcpcd[606]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.[0m
[2mserver # [   10.474805] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4[0m
[2mclient1 # [   10.508938] dhcpcd[606]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.[0m
[2mclient1 # [   10.516814] dhcpcd[606]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.[0m
[2mclient1 # [   10.519583] nscd[768]: 768 monitoring file `/etc/netgroup` (7)[0m
[2mclient1 # [   10.522309] systemd[1]: Started DHCP Client.[0m
[2mclient1 # [   10.523324] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.525633] nscd[768]: 768 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.526661] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.533673] nscd[768]: 768 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.537290] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.538268] nscd[768]: 768 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.540466] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.543871] nscd[768]: 768 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   10.488208] dhcpcd[615]: eth0: soliciting a DHCP lease[0m
[2mclient1 # [   10.546461] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.547848] nscd[768]: 768 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   10.550621] nscd[768]: 768 monitoring directory `/etc` (2)[0m
[2mclient1 # [   10.551475] dhcpcd[616]: eth0: soliciting an IPv6 router[0m
[2mclient2 # [   10.504064] dhcpcd[615]: eth0: IAID 00:12:34:56[0m
[2mserver # [   10.451756] systemd[1]: Found device /dev/ttyS0.[0m
[2mclient2 # [   10.520799] systemd[1]: Found device /dev/ttyS0.[0m
[2mserver # [   10.462238] dhcpcd[616]: eth0: soliciting a DHCP lease[0m
[2mclient2 # [   10.646676] NET: Registered PF_PACKET protocol family[0m
[2mclient1 # [   10.628660] dhcpcd[616]: eth0: IAID 00:12:34:56[0m
[2mclient2 # [   10.572044] dhcpcd[615]: eth0: offered 10.0.2.15 from 10.0.2.2[0m
[2mclient2 # [   10.576486] dhcpcd[615]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mclient2 # [   10.578367] dhcpcd[615]: eth0: adding route to 10.0.2.0/24[0m
[2mclient2 # [   10.580510] dhcpcd[615]: eth0: adding default route via 10.0.2.2[0m
[2mclient2 # [   10.671837] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6[0m
[2mclient2 # [   10.673231] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5[0m
[2mserver # [   10.614846] NET: Registered PF_PACKET protocol family[0m
[2mserver # [   10.541955] dhcpcd[616]: eth0: IAID 00:12:34:56[0m
[2mserver # [   10.549518] dhcpcd[616]: eth0: offered 10.0.2.15 from 10.0.2.2[0m
[2mclient1 # [   10.679949] systemd[1]: Found device /dev/ttyS0.[0m
[2mserver # [   10.553478] dhcpcd[616]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mserver # [   10.555894] dhcpcd[616]: eth0: adding route to 10.0.2.0/24[0m
[2mserver # [   10.557994] dhcpcd[616]: eth0: adding default route via 10.0.2.2[0m
[2mclient1 # [   10.802151] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6[0m
[2mclient1 # [   10.803581] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5[0m
[2mclient1 # [   10.747682] systemd[1]: Found device Virtio network device.[0m
[2mclient2 # [   10.713803] systemd[1]: Found device Virtio network device.[0m
[2mclient1 # [   10.771912] systemd[1]: Starting Address configuration of eth1...[0m
[2mserver # [   10.745485] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6[0m
[2mserver # [   10.748500] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5[0m
[2mclient2 # [   10.745915] systemd[1]: Starting Address configuration of eth1...[0m
[2mserver # [   10.782045] cryptd: max_cpu_qlen set to 1000[0m
[2mclient2 # [   10.781807] nscd[694]: 694 monitored file `/etc/resolv.conf` was written to[0m
[2mclient1 # [   10.939299] cryptd: max_cpu_qlen set to 1000[0m
[2mclient1 # [   10.963017] 8021q: adding VLAN 0 to HW filter on device eth1[0m
[2mclient1 # [   10.882003] dhcpcd[616]: eth0: soliciting an IPv6 router[0m
[2mclient1 # [   10.898632] network-addresses-eth1-start[782]: adding address 192.168.1.1/24... done[0m
[2mclient2 # [   10.939321] 8021q: adding VLAN 0 to HW filter on device eth1[0m
[2mserver # [   10.796746] nscd[701]: 701 monitored file `/etc/resolv.conf` was written to[0m
[2mclient2 # [   10.868592] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mclient1 # [   10.930238] systemd[1]: Finished Address configuration of eth1.[0m
[2mclient2 # [   10.881046] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient1 # [   10.949809] systemd[1]: Starting Networking Setup...[0m
[2mclient2 # [   10.898039] network-addresses-eth1-start[752]: adding address 192.168.1.2/24... done[0m
[2mclient2 # [   10.901320] systemd[1]: Stopped Name Service Cache Daemon.[0m
[2mserver # [   10.843965] systemd[1]: Found device Virtio network device.[0m
[2mclient1 # [   11.072283] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console[0m
[2mclient1 # [   11.089314] Console: switching to colour dummy device 80x25[0m
[2mclient2 # [   11.033538] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console[0m
[2mserver # [   10.874642] systemd[1]: Starting Address configuration of eth1...[0m
[2mclient1 # [   11.094216] [drm] Found bochs VGA, ID 0xb0c5.[0m
[2mclient1 # [   11.094829] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.[0m
[2mclient2 # [   10.950373] systemd[1]: Finished Address configuration of eth1.[0m
[2mclient2 # [   11.046980] cryptd: max_cpu_qlen set to 1000[0m
[2mclient1 # [   11.110564] [drm] Found EDID data blob.[0m
[2mclient1 # [   11.117323] AVX2 version of gcm_enc/dec engaged.[0m
[2mclient1 # [   11.122583] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0[0m
[2mclient1 # [   11.123651] AES CTR mode by8 optimization enabled[0m
[2mclient2 # [   11.069219] Console: switching to colour dummy device 80x25[0m
[2mclient2 # [   10.987339] systemd[1]: Starting Networking Setup...[0m
[2mserver # [   10.928022] systemd[1]: Stopping Name Service Cache Daemon...[0m
[2mserver # [   10.933923] systemd[1]: nscd.service: Deactivated successfully.[0m
[2mclient2 # [   11.098070] [drm] Found bochs VGA, ID 0xb0c5.[0m
[2mclient2 # [   11.098819] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.[0m
[2mserver # [   10.949565] systemd[1]: Stopped Name Service Cache Daemon.[0m
[2mclient2 # [   11.122638] [drm] Found EDID data blob.[0m
[2mclient2 # [   11.039313] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mserver # [   11.069234] 8021q: adding VLAN 0 to HW filter on device eth1[0m
[2mclient2 # [   11.160186] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0[0m
[2mclient2 # [   11.081213] dhcpcd[605]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.[0m
[2mserver # [   11.013814] network-addresses-eth1-start[761]: adding address 192.168.1.3/24... done[0m
[2mclient2 # [   11.088634] dhcpcd[605]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.[0m
[2mclient2 # [   11.098909] dhcpcd[605]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.[0m
[2mserver # [   11.044653] systemd[1]: Starting Name Service Cache Daemon...[0m
[2mclient2 # [   11.123108] nscd[780]: 780 monitoring file `/etc/passwd` (1)[0m
[2mclient2 # [   11.142639] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mserver # [   11.082783] systemd[1]: Finished Address configuration of eth1.[0m
[2mclient2 # [   11.149513] systemd[1]: Started DHCP Client.[0m
[2mclient2 # [   11.167066] nscd[780]: 780 monitoring file `/etc/group` (3)[0m
[2mclient2 # [   11.178465] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [   11.206209] AVX2 version of gcm_enc/dec engaged.[0m
[2mserver # [   11.121697] nscd[782]: 782 monitoring file `/etc/passwd` (1)[0m
[2mserver # [   11.124915] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.145538] nscd[782]: 782 monitoring file `/etc/group` (3)[0m
[2mserver # [   11.239023] AES CTR mode by8 optimization enabled[0m
[2mserver # [   11.152185] systemd[1]: Starting Networking Setup...[0m
[2mserver # [   11.165670] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.184930] dhcpcd[605]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.[0m
[2mserver # [   11.196763] dhcpcd[605]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.[0m
[2mserver # [   11.209021] nscd[782]: 782 monitoring file `/etc/hosts` (4)[0m
[2mserver # [   11.216630] systemd[1]: Started DHCP Client.[0m
[2mserver # [   11.225587] dhcpcd[605]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.[0m
[2mserver # [   11.238648] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.243712] systemd[1]: Started Name Service Cache Daemon.[0m
[2mserver # [   11.253106] nscd[782]: 782 monitoring file `/etc/resolv.conf` (5)[0m
[2mserver # [   11.264567] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.269548] nscd[782]: 782 monitoring file `/etc/services` (6)[0m
[2mserver # [   11.272735] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.283671] nscd[782]: 782 monitoring file `/etc/netgroup` (7)[0m
[2mserver # [   11.287593] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.290590] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   11.297348] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.300748] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   11.309813] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.313742] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   11.317648] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.320449] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   11.327181] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.330147] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   11.337630] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   11.339853] dhcpcd[616]: eth0: soliciting an IPv6 router[0m
[2mserver # [   11.478502] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console[0m
[2mclient1 # [   11.157877] fbcon: bochs-drmdrmfb (fb0) is primary device[0m
[2mserver # [   11.495478] Console: switching to colour dummy device 80x25[0m
[2mserver # [   11.511407] [drm] Found bochs VGA, ID 0xb0c5.[0m
[2mserver # [   11.512188] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.[0m
[2mserver # [   11.530969] [drm] Found EDID data blob.[0m
[2mserver # [   11.545678] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0[0m
[2mserver # [   11.465963] systemd[1]: Found device /dev/hvc0.[0m
[2mserver # [   11.473735] systemd[1]: Finished Networking Setup.[0m
[2mserver # [   11.494689] systemd[1]: Started backdoor.service.[0m
[2mclient1 # [   11.603594] Console: switching to colour frame buffer device 160x50[0m
[2mclient1 # [   11.724304] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device[0m
[2mclient1 # [   11.153760] dhcpcd[616]: eth0: rebinding lease of 10.0.2.15[0m
[2mclient1 # [   11.642887] systemd[1]: Finished Networking Setup.[0m
[2mclient1 # [   11.651241] dhcpcd[616]: eth0: leased 10.0.2.15 for 86400 seconds[0m
[2mclient2 # [   11.276628] fbcon: bochs-drmdrmfb (fb0) is primary device[0m
[2mclient1 # [   11.659500] systemd[1]: Starting Extra networking commands....[0m
[2mserver # [   11.534704] systemd[1]: Starting Extra networking commands....[0m
[2mclient1 # [   11.665090] systemd[1]: Finished Extra networking commands..[0m
[2mclient1 # [   11.668094] systemd[1]: Reached target Network.[0m
[2mclient1 # [   11.672373] systemd[1]: Reached target Network is Online.[0m
[2mclient1 # [   11.673221] systemd[1]: Starting Permit User Sessions...[0m
[2mserver # connecting to host...[0m
[2mclient1 # [   11.673950] systemd[1]: Finished Permit User Sessions.[0m
[2mclient1 # [   11.682376] systemd[1]: Started Getty on tty1.[0m
[2mclient1 # [   11.686213] systemd[1]: Reached target Login Prompts.[0m
[2mclient1 # [   11.691790] systemd[1]: Found device /dev/hvc0.[0m
[2mserver # [   11.572019] systemd[1]: Finished Extra networking commands..[0m
[2mserver # [   11.599792] systemd[1]: Reached target Network.[0m
[2mserver # [   11.606662] systemd[1]: Reached target Network is Online.[0m
[2mclient2 # [   11.435227] AVX2 version of gcm_enc/dec engaged.[0m
[2mclient2 # [   11.435264] AES CTR mode by8 optimization enabled[0m
[2mclient2 # [   11.688925] Console: switching to colour frame buffer device 160x50[0m
[2mclient2 # [   11.796534] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device[0m
[2mclient2 # [   11.192595] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mserver # [   11.643779] systemd[1]: Starting Nginx Web Server...[0m
[2mclient1 # [   11.705083] systemd[1]: Started backdoor.service.[0m
[2mclient2 # [   11.717887] systemd[1]: Finished Networking Setup.[0m
[2mclient1 # connecting to host...[0m
[2mclient2 # [   11.719026] nscd[780]: 780 monitoring file `/etc/hosts` (4)[0m
[2mclient2 # [   11.729081] systemd[1]: Starting Extra networking commands....[0m
[2mclient2 # [   11.735048] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   11.744318] systemd[1]: Finished Extra networking commands..[0m
[2mclient2 # [   11.747432] nscd[780]: 780 monitoring file `/etc/resolv.conf` (5)[0m
[2mclient2 # [   11.750601] systemd[1]: Reached target Network.[0m
[2mclient2 # [   11.752529] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mserver # [   11.682575] systemd[1]: Starting Seafile server...[0m
[2mclient2 # [   11.754473] systemd[1]: Reached target Network is Online.[0m
[2mclient2 # [   11.760909] nscd[780]: 780 monitoring file `/etc/services` (6)[0m
[2mclient2 # [   11.764853] systemd[1]: Starting Permit User Sessions...[0m
[2mclient2 # [   11.775569] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mserver # [   11.722739] systemd[1]: Starting Permit User Sessions...[0m
[2mserver # [   11.730816] dhcpcd[616]: eth0: Router Advertisement from fe80::2[0m
[2mclient1 # [   11.785011] systemd[1]: Reached target Multi-User System.[0m
[2mclient2 # [   11.784971] systemd[1]: Finished Permit User Sessions.[0m
[2mclient2 # connecting to host...[0m
[2mclient2 # [   11.851105] nscd[780]: 780 monitoring file `/etc/netgroup` (7)[0m
[2mclient1 # [   12.012603] systemd[1]: Startup finished in 5.358s (kernel) + 6.652s (userspace) = 12.010s.[0m
[2mclient2 # [   11.954420] systemd[1]: Started Getty on tty1.[0m
[2mclient2 # [   11.961974] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   11.967018] systemd[1]: Reached target Login Prompts.[0m
[2mclient2 # [   11.975025] dhcpcd[615]: eth0: soliciting an IPv6 router[0m
[2mclient2 # [   11.980540] systemd[1]: Found device /dev/hvc0.[0m
[2mclient2 # [   11.985083] nscd[780]: 780 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   11.990392] systemd[1]: Started backdoor.service.[0m
[2mclient2 # [   11.995695] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   12.002582] systemd[1]: Reached target Multi-User System.[0m
[2mclient2 # [   12.008129] nscd[780]: 780 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient1 # [   12.158702] kvm: Nested Virtualization enabled[0m
[2mclient1 # [   12.159312] SVM: kvm: Nested Paging enabled[0m
[2mclient2 # [   12.011610] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   12.015607] nscd[780]: 780 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   12.019808] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   12.023636] nscd[780]: 780 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   12.028670] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   12.031885] nscd[780]: 780 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mclient2 # [   12.036441] nscd[780]: 780 monitoring directory `/etc` (2)[0m
[2mclient2 # [   12.040730] dhcpcd[615]: eth0: Router Advertisement from fe80::2[0m
[2mclient2 # [   12.044587] dhcpcd[615]: eth0: adding address fec0::5054:ff:fe12:3456/64[0m
[2mclient2 # [   12.048898] dhcpcd[615]: eth0: adding route to fec0::/64[0m
[2mclient1 # [   12.200330] ppdev: user-space parallel port driver[0m
[2mclient2 # [   12.054452] dhcpcd[615]: eth0: adding default route via fe80::2[0m
[2mclient1 # [   12.158763] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.[0m
[2mclient2 # [   12.118754] systemd[1]: Startup finished in 5.278s (kernel) + 6.838s (userspace) = 12.117s.[0m
[2mclient1 # [   12.278780] EDAC MC: Ver: 3.0.0[0m
[2mclient1 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device[0m
[2mclient1 # sh: no job control in this shell[0m
[2mclient2 # sh: cannot set terminal process group (-1): Inappropriate ioctl for device[0m
[2mclient2 # sh: no job control in this shell[0m
[2mclient2 # [   12.352423] kvm: Nested Virtualization enabled[0m
[2mclient2 # [   12.353137] SVM: kvm: Nested Paging enabled[0m
[2mclient1 # [   12.357515] dhcpcd[616]: eth0: Router Advertisement from fe80::2[0m
[2mclient1 # [   12.362530] dhcpcd[616]: eth0: adding address fec0::5054:ff:fe12:3456/64[0m
[2mclient1 # [   12.364848] dhcpcd[616]: eth0: adding route to fec0::/64[0m
[2mserver # [   11.827475] fbcon: bochs-drmdrmfb (fb0) is primary device[0m
[2mclient1 # [   12.367766] dhcpcd[616]: eth0: adding default route via fe80::2[0m
[2mclient2 # [   12.418058] EDAC MC: Ver: 3.0.0[0m
[2mclient1 # [   12.394592] systemd-logind[654]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)[0m
[2mclient1 # [   12.399478] systemd-logind[654]: Watching system buttons on /dev/input/event2 (Power Button)[0m
[2mclient1 # [   12.401351] systemd-logind[654]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)[0m
[2mclient2 # [   12.438680] ppdev: user-space parallel port driver[0m
[2mclient2 # [   12.381365] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.[0m
[2mserver # [   12.326733] Console: switching to colour frame buffer device 160x50[0m
[2mserver # [   12.444537] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device[0m
server: connected to guest root shell
server: (connecting took 12.90 seconds)
(finished: waiting for the VM to finish booting, in 12.99 seconds)
[2mserver # [   11.737857] dhcpcd[616]: eth0: adding address fec0::5054:ff:fe12:3456/64[0m
[2mserver # [   12.407037] systemd[1]: Finished Permit User Sessions.[0m
[2mserver # [   12.427720] dhcpcd[616]: eth0: adding route to fec0::/64[0m
[2mserver # [   12.442349] systemd[1]: Started Getty on tty1.[0m
[2mclient2 # [   12.467900] systemd-logind[645]: Watching system buttons on /dev/input/event2 (Power Button)[0m
[2mclient2 # [   12.474105] systemd-logind[645]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)[0m
[2mclient2 # [   12.488357] systemd-logind[645]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)[0m
[2mserver # [   12.445553] dhcpcd[616]: eth0: adding default route via fe80::2[0m
[2mserver # [   12.455925] systemd[1]: Reached target Login Prompts.[0m
[2mserver # [   12.464704] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   12.482124] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   12.487675] nscd[782]: 782 monitoring file `/etc/passwd` (1)[0m
[2mserver # sh: cannot set terminal process group (-1): Inappropriate ioctl for device[0m
[2mserver # sh: no job control in this shell[0m
[2mserver # [   12.494574] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   12.503630] nscd[782]: 782 monitoring file `/etc/nsswitch.conf` (8)[0m
[2mserver # [   12.513652] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   12.524701] nscd[782]: 782 monitoring file `/etc/group` (3)[0m
[2mserver # [   12.530983] nscd[782]: 782 monitoring directory `/etc` (2)[0m
[2mserver # [   12.814427] kvm: Nested Virtualization enabled[0m
[2mserver # [   12.814999] SVM: kvm: Nested Paging enabled[0m
[2mserver # [   12.979838] EDAC MC: Ver: 3.0.0[0m
[2mserver # [   12.924463] nginx-pre-start[861]: nginx: the configuration file /nix/store/5l5vabafbbvljsi80982lak58av9j4hc-nginx.conf syntax is ok[0m
[2mserver # [   12.927353] nginx-pre-start[861]: nginx: configuration file /nix/store/5l5vabafbbvljsi80982lak58av9j4hc-nginx.conf test is successful[0m
[2mserver # [   12.996863] systemd[1]: Started Nginx Web Server.[0m
[2mserver # [   13.231484] ppdev: user-space parallel port driver[0m
[2mserver # [   13.280481] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.[0m
[2mserver # [   13.361223] systemd-logind[655]: Watching system buttons on /dev/input/event2 (Power Button)[0m
[2mserver # [   13.368209] systemd-logind[655]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)[0m
[2mserver # [   13.376792] systemd-logind[655]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)[0m
[2mserver # [   15.533836] systemd[1]: Started Seafile server.[0m
[2mserver # [   15.579668] systemd[1]: Starting Seafile Server Web Frontend...[0m
(finished: waiting for unit seaf-server.service, in 16.72 seconds)
server: [1m[32mwaiting for file ‘/run/seafile/seafile.sock‘[0m
(finished: waiting for file ‘/run/seafile/seafile.sock‘, in 0.07 seconds)
(finished: subtest: start seaf-server, in 16.79 seconds)
[1m[32msubtest: start seahub[0m
server: [1m[32mwaiting for unit seahub.service[0m
[2mserver # [   40.580860] seahub-pre-start[968]: Warning: File comment has changed since version 6.3, while table `base_filecomment` is not migrated yet, please consider migrate it according to v6.3.0 release note, otherwise the file comment feature will not work correctly.[0m
[2mserver # [   40.583653] seahub-pre-start[968]:[0m
[2mserver # [   40.588564] seahub-pre-start[968]: Operations to perform:[0m
[2mserver # [   40.589379] seahub-pre-start[968]:   Apply all migrations: abuse_reports, admin_log, api2, auth, avatar, base, captcha, contacts, contenttypes, database, django_cas_ng, drafts, file_participants, file_tags, group, institutions, invitations, notifications, ocm, ocm_via_webdav, options, organizations, profile, registration, related_files, repo_api_tokens, repo_auto_delete, repo_tags, revision_tag, role_permissions, sessions, share, sysadmin_extra, tags, termsandconditions, trusted_ip, two_factor, wiki[0m
[2mserver # [   40.595553] seahub-pre-start[968]: Running migrations:[0m
[2mserver # [   40.672980] seahub-pre-start[968]:   Applying abuse_reports.0001_initial... OK[0m
[2mserver # [   40.736404] seahub-pre-start[968]:   Applying admin_log.0001_initial... OK[0m
[2mserver # [   40.774872] seahub-pre-start[968]:   Applying api2.0001_initial... OK[0m
[2mserver # [   40.818394] seahub-pre-start[968]:   Applying contenttypes.0001_initial... OK[0m
[2mserver # [   40.880045] seahub-pre-start[968]:   Applying contenttypes.0002_remove_content_type_name... OK[0m
[2mserver # [   40.974606] seahub-pre-start[968]:   Applying auth.0001_initial... OK[0m
[2mserver # [   41.022084] seahub-pre-start[968]:   Applying auth.0002_alter_permission_name_max_length... OK[0m
[2mserver # [   41.071421] seahub-pre-start[968]:   Applying auth.0003_alter_user_email_max_length... OK[0m
[2mserver # [   41.106432] seahub-pre-start[968]:   Applying auth.0004_alter_user_username_opts... OK[0m
[2mserver # [   41.145753] seahub-pre-start[968]:   Applying auth.0005_alter_user_last_login_null... OK[0m
[2mserver # [   41.175916] seahub-pre-start[968]:   Applying auth.0006_require_contenttypes_0002... OK[0m
[2mserver # [   41.217936] seahub-pre-start[968]:   Applying auth.0007_alter_validators_add_error_messages... OK[0m
[2mserver # [   41.264710] seahub-pre-start[968]:   Applying auth.0008_alter_user_username_max_length... OK[0m
[2mserver # [   41.300505] seahub-pre-start[968]:   Applying auth.0009_alter_user_last_name_max_length... OK[0m
[2mserver # [   41.345541] seahub-pre-start[968]:   Applying auth.0010_alter_group_name_max_length... OK[0m
[2mserver # [   41.388853] seahub-pre-start[968]:   Applying auth.0011_update_proxy_permissions... OK[0m
[2mserver # [   41.448036] seahub-pre-start[968]:   Applying auth.0012_alter_user_first_name_max_length... OK[0m
[2mserver # [   41.477426] seahub-pre-start[968]:   Applying avatar.0001_initial... OK[0m
[2mserver # [   41.539998] seahub-pre-start[968]:   Applying tags.0001_initial... OK[0m
[2mserver # [   41.629879] seahub-pre-start[968]:   Applying group.0001_initial... OK[0m
[2mserver # [   41.750941] seahub-pre-start[968]:   Applying base.0001_initial... OK[0m
[2mserver # [   41.798548] seahub-pre-start[968]:   Applying base.0002_reposecretkey... OK[0m
[2mserver # [   41.864588] seahub-pre-start[968]:   Applying base.0003_auto_20181016_1242... OK[0m
[2mserver # [   41.909413] seahub-pre-start[968]:   Applying captcha.0001_initial... OK[0m
[2mserver # [   41.973351] seahub-pre-start[968]:   Applying contacts.0001_initial... OK[0m
[2mserver # [   42.011470] seahub-pre-start[968]:   Applying database.0001_initial... OK[0m
[2mserver # [   42.062573] seahub-pre-start[968]:   Applying database.0002_auto_20190129_2304... OK[0m
[2mserver # [   42.167956] seahub-pre-start[968]:   Applying django_cas_ng.0001_initial... OK[0m
[2mserver # [   42.223624] seahub-pre-start[968]:   Applying django_cas_ng.0002_auto_20180410_0948... OK[0m
[2mserver # [   42.349816] seahub-pre-start[968]:   Applying drafts.0001_initial... OK[0m
[2mserver # [   42.409815] seahub-pre-start[968]:   Applying drafts.0002_draftreview_author... OK[0m
[2mserver # [   42.551921] seahub-pre-start[968]:   Applying drafts.0003_auto_20190301_0648... OK[0m
[2mserver # [   42.599102] seahub-pre-start[968]:   Applying drafts.0004_auto_20190610_0628... OK[0m
[2mserver # [   42.686550] seahub-pre-start[968]:   Applying file_participants.0001_initial... OK[0m
[2mserver # [   42.764019] seahub-pre-start[968]:   Applying repo_tags.0001_initial... OK[0m
[2mserver # [   42.849849] seahub-pre-start[968]:   Applying file_tags.0001_initial... OK[0m
[2mserver # [   42.914823] seahub-pre-start[968]:   Applying file_tags.0002_remove_filetags_parent_folder_uuid... OK[0m
[2mserver # [   42.988961] seahub-pre-start[968]:   Applying institutions.0001_initial... OK[0m
[2mserver # [   43.079038] seahub-pre-start[968]:   Applying institutions.0002_institutionquota... OK[0m
[2mserver # [   43.160634] seahub-pre-start[968]:   Applying institutions.0003_auto_20180426_0710... OK[0m
[2mserver # [   43.229409] seahub-pre-start[968]:   Applying invitations.0001_initial... OK[0m
[2mserver # [   43.280126] seahub-pre-start[968]:   Applying invitations.0002_invitation_invite_type... OK[0m
[2mserver # [   43.335795] seahub-pre-start[968]:   Applying invitations.0003_auto_20160510_1703... OK[0m
[2mserver # [   43.397012] seahub-pre-start[968]:   Applying invitations.0004_auto_20160629_1610... OK[0m
[2mserver # [   43.430901] seahub-pre-start[968]:   Applying invitations.0005_auto_20160629_1614... OK[0m
[2mserver # [   43.510930] seahub-pre-start[968]:   Applying notifications.0001_initial... OK[0m
[2mserver # [   43.574832] seahub-pre-start[968]:   Applying notifications.0002_auto_20180426_0710... OK[0m
[2mserver # [   43.635879] seahub-pre-start[968]:   Applying notifications.0003_auto_20181115_0825... OK[0m
[2mserver # [   43.725493] seahub-pre-start[968]:   Applying ocm.0001_initial... OK[0m
[2mserver # [   43.824166] seahub-pre-start[968]:   Applying ocm_via_webdav.0001_initial... OK[0m
[2mserver # [   43.913753] seahub-pre-start[968]:   Applying ocm_via_webdav.0002_auto_20210926_1503... OK[0m
[2mserver # [   44.017940] seahub-pre-start[968]:   Applying ocm_via_webdav.0003_auto_20210926_1505... OK[0m
[2mserver # [   44.064688] seahub-pre-start[968]:   Applying ocm_via_webdav.0004_receivedshares_is_dir... OK[0m
[2mserver # [   44.135466] seahub-pre-start[968]:   Applying options.0001_initial... OK[0m
[2mserver # [   44.183595] seahub-pre-start[968]:   Applying options.0002_auto_20181107_0811... OK[0m
[2mserver # [   44.265363] seahub-pre-start[968]:   Applying organizations.0001_initial... OK[0m
[2mserver # [   44.352412] seahub-pre-start[968]:   Applying organizations.0002_orgsettings... OK[0m
[2mserver # [   44.405416] seahub-pre-start[968]:   Applying organizations.0003_auto_20190116_0323... OK[0m
[2mserver # [   44.549851] seahub-pre-start[968]:   Applying profile.0001_initial... OK[0m
[2mserver # [   44.603052] seahub-pre-start[968]:   Applying profile.0002_auto_20190122_0225... OK[0m
[2mserver # [   44.642496] seahub-pre-start[968]:   Applying registration.0001_initial... OK[0m
[2mserver # [   44.739800] seahub-pre-start[968]:   Applying related_files.0001_initial... OK[0m
[2mserver # [   44.827859] seahub-pre-start[968]:   Applying repo_api_tokens.0001_initial... OK[0m
[2mserver # [   44.879400] seahub-pre-start[968]:   Applying repo_auto_delete.0001_initial... OK[0m
[2mserver # [   44.952599] seahub-pre-start[968]:   Applying revision_tag.0001_initial... OK[0m
[2mserver # [   45.003990] seahub-pre-start[968]:   Applying role_permissions.0001_initial... OK[0m
[2mserver # [   45.086017] seahub-pre-start[968]:   Applying sessions.0001_initial... OK[0m
[2mserver # [   45.206161] seahub-pre-start[968]:   Applying share.0001_initial... OK[0m
[2mserver # [   45.284886] seahub-pre-start[968]:   Applying sysadmin_extra.0001_initial... OK[0m
[2mserver # [   45.394397] seahub-pre-start[968]:   Applying termsandconditions.0001_initial... OK[0m
[2mserver # [   45.484493] seahub-pre-start[968]:   Applying trusted_ip.0001_initial... OK[0m
[2mserver # [   45.599454] seahub-pre-start[968]:   Applying two_factor.0001_initial... OK[0m
[2mserver # [   45.643732] seahub-pre-start[968]:   Applying wiki.0001_initial... OK[0m
[2mserver # [   45.722793] seahub-pre-start[968]:   Applying wiki.0002_auto_20180326_0548... OK[0m
[2mserver # [   48.861536] seahub-pre-start[968]:   Applying wiki.0003_auto_20180428_0619... OK[0m
[2mserver # [   49.681497] seahub-pre-start[1082]: spawn /nix/store/3aac3nyzvzn3sdq6a0ng7q9w9yhpl2nr-seahub-9.0.6/manage.py createsuperuser --email=admin@example.com[0m
[2mserver # [   59.787436] seahub-pre-start[1082]: seafile_password[0m
[2mserver # [   69.696901] seahub-pre-start[1082]: Password:[0m
[2mserver # [   79.837918] seahub-pre-start[1082]: Password (again):[0m
[2mserver # [   79.899796] systemd[1]: seahub.service: Found left-over process 1083 (.manage.py-wrap) in control group while starting unit. Ignoring.[0m
[2mserver # [   79.916722] systemd[1]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.[0m
[2mserver # [   79.932098] systemd[1]: Started Seafile Server Web Frontend.[0m
[2mserver # [   79.991464] systemd[1]: Reached target Seafile components.[0m
[2mserver # [   80.007618] systemd[1]: Reached target Multi-User System.[0m
[2mserver # [   80.107791] systemd[1]: Startup finished in 5.212s (kernel) + 1min 14.894s (userspace) = 1min 20.106s.[0m
(finished: waiting for unit seahub.service, in 63.96 seconds)
server: [1m[32mwaiting for unit nginx.service[0m
(finished: waiting for unit nginx.service, in 0.58 seconds)
server: [1m[32mwaiting for file ‘/run/seahub/gunicorn.sock‘[0m
[2mserver # [   88.714390] gunicorn[1186]: [2022-07-20 16:46:49 +0000] [1186] [INFO] Starting gunicorn 20.1.0[0m
[2mserver # [   88.716974] gunicorn[1186]: [2022-07-20 16:46:49 +0000] [1186] [INFO] Listening at: unix:/run/seahub/gunicorn.sock (1186)[0m
[2mserver # [   88.718717] gunicorn[1186]: [2022-07-20 16:46:49 +0000] [1186] [INFO] Using worker: sync[0m
[2mserver # [   88.729891] gunicorn[1226]: [2022-07-20 16:46:49 +0000] [1226] [INFO] Booting worker with pid: 1226[0m
[2mserver # [   88.737618] gunicorn[1227]: [2022-07-20 16:46:49 +0000] [1227] [INFO] Booting worker with pid: 1227[0m
[2mserver # [   88.817457] gunicorn[1228]: [2022-07-20 16:46:49 +0000] [1228] [INFO] Booting worker with pid: 1228[0m
[2mserver # [   88.924932] gunicorn[1229]: [2022-07-20 16:46:49 +0000] [1229] [INFO] Booting worker with pid: 1229[0m
(finished: waiting for file ‘/run/seahub/gunicorn.sock‘, in 9.00 seconds)
(finished: subtest: start seahub, in 73.55 seconds)
[1m[32msubtest: client1 fetch seahub page[0m
client1: [1m[32mmust succeed: curl -L http://server | grep 'Log In' >&2[0m
client1: [1m[32mwaiting for the VM to finish booting[0m
client1: connected to guest root shell
client1: (connecting took 0.00 seconds)
(finished: waiting for the VM to finish booting, in 0.00 seconds)
[2mclient1 #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current[0m
[2mclient1 #                                  Dload  Upload   Total   Spent    Left  Speed[0m
[2mclient1 #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0[0m
[2mclient1 #   0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0  0     0    0     0    0     0      0      0 --:--:--  0:00:07 --:--:--     0<title>Log In - Private Seafile</title>[0m
[2mclient1 #     <h1 class="login-panel-hd">Log In</h1>[0m
[2mclient1 #         <button type="submit" class="submit btn btn-primary btn-block">Log In</button>[0m
[2mclient1 # 100 12147  100 12147    0     0   1497      0  0:00:08  0:00:08 --:--:--  3833[0m
(finished: must succeed: curl -L http://server | grep 'Log In' >&2, in 8.69 seconds)
(finished: subtest: client1 fetch seahub page, in 8.69 seconds)
[1m[32msubtest: client1 connect[0m
client1: [1m[32mwaiting for unit default.target[0m
(finished: waiting for unit default.target, in 0.20 seconds)
client1: [1m[32mmust succeed: seaf-cli init -d . >&2[0m
[2mclient1 # Writen seafile data directory /tmp/seafile-data to /root/.ccnet/seafile.ini[0m
(finished: must succeed: seaf-cli init -d . >&2, in 1.52 seconds)
client1: [1m[32mmust succeed: seaf-cli start >&2[0m
[2mclient1 # New device id created[0m
[2mclient1 # Starting seafile daemon ...[0m
[2mclient1 # Started: seafile daemon ...[0m
(finished: must succeed: seaf-cli start >&2, in 0.78 seconds)
client1: [1m[32mmust succeed: seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2[0m
[2mclient1 # Traceback (most recent call last):[0m
[2mclient1 #   File "/nix/store/m9l13ks1gsq3mivhdslbhniqz6hv7ni3-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 1005, in <module>[0m
[2mclient1 #     main()[0m
[2mclient1 #   File "/nix/store/m9l13ks1gsq3mivhdslbhniqz6hv7ni3-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 1001, in main[0m
[2mclient1 #     args.func(args)[0m
[2mclient1 #   File "/nix/store/m9l13ks1gsq3mivhdslbhniqz6hv7ni3-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 434, in seaf_list_remote[0m
[2mclient1 #     token = get_token(url, username, password, tfa, conf_dir)[0m
[2mclient1 #   File "/nix/store/m9l13ks1gsq3mivhdslbhniqz6hv7ni3-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 302, in get_token[0m
[2mclient1 #     token_json = urlopen("%s/api2/auth-token/" % url, data=data, headers=headers)[0m
[2mclient1 #   File "/nix/store/m9l13ks1gsq3mivhdslbhniqz6hv7ni3-seafile-shared-8.0.3/bin/.seaf-cli-wrapped", line 235, in urlopen[0m
[2mclient1 #     resp = urllib.request.urlopen(req)[0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 216, in urlopen[0m
[2mclient1 #     return opener.open(url, data, timeout)[0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 525, in open[0m
[2mclient1 #     response = meth(req, response)[0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 634, in http_response[0m
[2mclient1 #     response = self.parent.error([0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 563, in error[0m
[2mclient1 #     return self._call_chain(*args)[0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 496, in _call_chain[0m
[2mclient1 #     result = func(*args)[0m
[2mclient1 #   File "/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/lib/python3.10/urllib/request.py", line 643, in http_error_default[0m
[2mclient1 #     raise HTTPError(req.full_url, code, msg, hdrs, fp)[0m
[2mclient1 # urllib.error.HTTPError: HTTP Error 400: Bad Request[0m
client1: output:
Test "client1 connect" failed with error: "command `seaf-cli list-remote -s http://server -u admin\@example.com -p seafile_password >&2` failed (exit code 1)"
[1m[32mcleanup[0m
kill machine (pid 8)
[2mclient1 # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/bin/python3.10)[0m
kill machine (pid 19)
[2mclient2 # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/bin/python3.10)[0m
kill machine (pid 30)
[2mserver # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/bin/python3.10)[0m
(finished: cleanup, in 0.20 seconds)
kill vlan (pid 7)
</pre>

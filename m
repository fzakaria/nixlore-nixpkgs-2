From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Wed, 09 Feb 2022 00:09:24 +0000
Message-ID: <158613.c1033187781@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1033187781
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh oh, I'm getting a failed build for `nixosTests.hadoop`, though not until about 19m in.  Both `hadoop-yarn` and `hadoop-hdfs` seem to be fine. I'll test against current master to see if I can reproduce it there.

Info follows below:

`c5n.metal` running, NixOS 21.11 on the `nixos-unstable` channel, building in a ramdisk:
```console
$ lscpu
Architecture:            x86_64
  CPU op-mode(s):        32-bit, 64-bit
  Address sizes:         46 bits physical, 48 bits virtual
  Byte Order:            Little Endian
CPU(s):                  72
  On-line CPU(s) list:   0-71
Vendor ID:               GenuineIntel
  Model name:            Intel(R) Xeon(R) Platinum 8124M CPU @ 3.00GHz
    CPU family:          6
    Model:               85
    Thread(s) per core:  2
    Core(s) per socket:  18
    Socket(s):           2
    Stepping:            4
    CPU max MHz:         3500.0000
    CPU min MHz:         1200.0000
    BogoMIPS:            6000.00
    Flags:               fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush dts acpi mmx fxsr sse sse2 ss ht tm pbe syscall nx pdpe1gb rdtscp lm constant_tsc art arch_perfmon pebs bts rep_good nopl xtopology nonstop_
                         tsc cpuid aperfmperf pni pclmulqdq dtes64 monitor ds_cpl vmx smx est tm2 ssse3 sdbg fma cx16 xtpr pdcm pcid dca sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand lahf_lm abm 3dnowprefetch cpu
                         id_fault epb cat_l3 cdp_l3 invpcid_single pti intel_ppin ssbd mba ibrs ibpb stibp tpr_shadow vnmi flexpriority ept vpid ept_ad fsgsbase tsc_adjust bmi1 hle avx2 smep bmi2 erms invpcid rtm cqm mpx rdt_a avx512f avx512dq r
                         dseed adx smap clflushopt clwb intel_pt avx512cd avx512bw avx512vl xsaveopt xsavec xgetbv1 xsaves cqm_llc cqm_occup_llc cqm_mbm_total cqm_mbm_local dtherm ida arat pln pts hwp hwp_act_window hwp_epp hwp_pkg_req pku ospke
                          md_clear flush_l1d
Virtualization features: 
  Virtualization:        VT-x
Caches (sum of all):     
  L1d:                   1.1 MiB (36 instances)
  L1i:                   1.1 MiB (36 instances)
  L2:                    36 MiB (36 instances)
  L3:                    49.5 MiB (2 instances)
NUMA:                    
  NUMA node(s):          2
  NUMA node0 CPU(s):     0-17,36-53
  NUMA node1 CPU(s):     18-35,54-71
Vulnerabilities:         
  Itlb multihit:         KVM: Mitigation: VMX disabled
  L1tf:                  Mitigation; PTE Inversion; VMX conditional cache flushes, SMT vulnerable
  Mds:                   Mitigation; Clear CPU buffers; SMT vulnerable
  Meltdown:              Mitigation; PTI
  Spec store bypass:     Mitigation; Speculative Store Bypass disabled via prctl and seccomp
  Spectre v1:            Mitigation; usercopy/swapgs barriers and __user pointer sanitization
  Spectre v2:            Mitigation; Full generic retpoline, IBPB conditional, IBRS_FW, STIBP conditional, RSB filling
  Srbds:                 Not affected
  Tsx async abort:       Mitigation; Clear CPU buffers; SMT vulnerable

$ lsmem
RANGE                                  SIZE  STATE REMOVABLE BLOCK
0x0000000000000000-0x000000307fffffff  194G online       yes  0-96

Memory block size:         2G
Total online memory:     194G
Total offline memory:      0B

$ time nix build github:connorbaker/nixpkgs#nixosTests.hadoop-hdfs --out-link hadoop-hdfs

real	2m35.571s
user	2m38.870s
sys	1m39.416s

$ time nix build github:connorbaker/nixpkgs#nixosTests.hadoop-yarn --out-link hadoop-yarn

real	0m27.148s
user	0m39.548s
sys	0m20.513s

$ time nix build github:connorbaker/nixpkgs#nixosTests.hadoop --out-link hadoop
error: builder for '/nix/store/kxzchmmkwh64ain16k7jsqwgxdmpg256-vm-test-run-unnamed.drv' failed with exit code 1;
       last 10 log lines:
       > kill vlan (pid 16)
       > kill vlan (pid 15)
       > kill vlan (pid 14)
       > kill vlan (pid 13)
       > kill vlan (pid 12)
       > kill vlan (pid 11)
       > kill vlan (pid 10)
       > kill vlan (pid 9)
       > kill vlan (pid 8)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/kxzchmmkwh64ain16k7jsqwgxdmpg256-vm-test-run-unnamed.drv'.

real	18m2.483s
user	20m10.371s
sys	7m27.104s
```
Logs for the failed tests are here: <https://gist.github.com/ConnorBaker/ec83223ed31256d9ba637d40f0ee4296>

I'm seeing a lot of
```console
java.io.IOException: Cannot run program "/run/wrappers/yarn-nodemanager/bin/container-executor": error=2, No such file or directory
```
repeated in the logs.

EDIT: Kind of unrelated, but is there a way to get `nix log` to strip ANSI color codes when outputting to a file?

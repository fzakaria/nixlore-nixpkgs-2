From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Fri, 03 Feb 2023 11:56:53 +0000
Message-ID: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using Zig version 0.10.1 from 006c3bd4dd2f5d1d2094047f307cbf9e2b73d9c5, certain operations (`zig build`, `zig run`, `zig fmt` on some files, possibly others) crash with SIGILL. A bit of debugging reveals it's the SSE4a-only instruction `insertq` (unavailable on Intel chips according to [wikipedia](https://en.wikipedia.org/wiki/SSE4#SSE4a)).

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
$ cat > hello.zig << EOF
const std = @import("std");

pub fn main() anyerror!void {
    std.debug.print("Hello, world!", .{});
}
EOF
```
2. ` $ nix run github:NixOS/nixpkgs/006c3bd4dd2f5d1d2094047f307cbf9e2b73d9c5#zig -- run hello.zig`

### Expected behavior
Hello, world!

### Actual behaviour
```
zsh: illegal hardware instruction (core dumped)  nix run github:NixOS/nixpkgs/006c3bd4dd2f5d1d2094047f307cbf9e2b73d9c5#zig -- 
```
### Screenshots
![screenshot-20230203-115428](https://user-images.githubusercontent.com/107689/216597659-28aebc60-7a88-4ce4-90db-d2922ae808f4.png)

### Additional context
Presumably happening because Zig 0.10 is the first to include the self-hosted compiler, which compiles with `-march=native` by default. See also #185665.
```
$ cat /proc/cpuinfo
processor	: 0
vendor_id	: GenuineIntel
cpu family	: 6
model		: 142
model name	: Intel(R) Core(TM) i7-8665U CPU @ 1.90GHz
stepping	: 12
microcode	: 0xde
cpu MHz		: 2112.003
cache size	: 8192 KB
physical id	: 0
siblings	: 1
core id		: 0
cpu cores	: 1
apicid		: 0
initial apicid	: 0
fpu		: yes
fpu_exception	: yes
cpuid level	: 22
wp		: yes
flags		: fpu vme de pse tsc msr pae mce cx8 apic sep mtrr pge mca cmov pat pse36 clflush mmx fxsr sse sse2 ss syscall nx pdpe1gb rdtscp lm constant_tsc arch_perfmon nopl xtopology tsc_reliable nonstop_tsc cpuid tsc_known_freq pni pclmulqdq ssse3 fma cx16 pcid sse4_1 sse4_2 x2apic movbe popcnt tsc_deadline_timer aes xsave avx f16c rdrand hypervisor lahf_lm abm 3dnowprefetch invpcid_single ssbd ibrs ibpb stibp ibrs_enhanced fsgsbase tsc_adjust bmi1 avx2 smep bmi2 invpcid rdseed adx smap clflushopt xsaveopt xsavec xgetbv1 xsaves arat md_clear flush_l1d arch_capabilities
bugs		: spectre_v1 spectre_v2 spec_store_bypass swapgs itlb_multihit srbds mmio_stale_data retbleed eibrs_pbrsb
bogomips	: 4224.00
clflush size	: 64
cache_alignment	: 64
address sizes	: 45 bits physical, 48 bits virtual
power management:
<snip>
```
### Notify maintainers

@aiotter @andrewrk @AndersonTorres @strager

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info
copying path '/nix/store/rmhwi0jcya8f87gzk2jjdwv4hifmmbb4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-21.11pre295280.fa0326ce523"`
 - channels(josh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214356

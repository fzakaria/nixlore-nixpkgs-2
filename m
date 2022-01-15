From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.23.0 -> 0.24.0
Date: Sat, 15 Jan 2022 09:23:41 +0000
Message-ID: <155080.r853531683@nixpkgs.nixlore.dev>
In-Reply-To: <155080@nixpkgs.nixlore.dev>
References: <155080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155080#pullrequestreview-853531683
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, bpftrace doesn't actually call any libbpf function directly? oO
(so there's no need for libbpf headers, but uses bcc's bcc/libbpf.h)

cmake actually fails the findlibbpf step:
```
-- Please install the libbpf development package (missing: LIBBPF_LIBRARIES LIBBPF_INCLUDE_DIRS) 
```
but continues building anyway and it all works, hmmm.. Ah, here it is:

before:
```
bpftrace --info
System
  OS: Linux 5.10.81 #1-NixOS SMP Sun Nov 21 12:46:37 UTC 2021
  Arch: x86_64

Build
  version: v0.14.1
  LLVM: 7.1.0
  foreach_sym: yes
  unsafe uprobe: no
  bfd: yes
  bpf_attach_kfunc: yes
  bcc_usdt_addsem: yes
  bcc bpf_attach_uprobe refcount: yes
  bcc library path resolution: yes
  libbpf: yes
  libbpf btf dump: yes
  libbpf btf dump type decl: yes
  libdw (DWARF support): yes

Kernel helpers
  probe_read: yes
  probe_read_str: yes
  probe_read_user: yes
  probe_read_user_str: yes
  probe_read_kernel: yes
  probe_read_kernel_str: yes
  get_current_cgroup_id: yes
  send_signal: yes
  override_return: no
  get_boot_ns: yes
  dpath: yes

Kernel features
  Instruction limit: 1000000
  Loop support: yes
  btf (depends on Build:libbpf): yes
  map batch (depends on Build:libbpf): yes
  uprobe refcount (depends on Build:bcc bpf_attach_uprobe refcount): yes

Map types
  hash: yes
  percpu hash: yes
  array: yes
  percpu array: yes
  stack_trace: yes
  perf_event_array: yes

Probe types
  kprobe: yes
  tracepoint: yes
  perf_event: yes
  kfunc: yes
  iter:task: yes
  iter:task_file: yes
```

after:
```
bpftrace --info
System
  OS: Linux 5.10.81 #1-NixOS SMP Sun Nov 21 12:46:37 UTC 2021
  Arch: x86_64

Build
  version: v0.14.1
  LLVM: 7.1.0
  foreach_sym: yes
  unsafe uprobe: no
  bfd: yes
  bpf_attach_kfunc: yes
  bcc_usdt_addsem: yes
  bcc bpf_attach_uprobe refcount: yes
  bcc library path resolution: yes
  libbpf: no
  libbpf btf dump: no
  libbpf btf dump type decl: no
  libdw (DWARF support): yes

Kernel helpers
  probe_read: yes
  probe_read_str: yes
  probe_read_user: yes
  probe_read_user_str: yes
  probe_read_kernel: yes
  probe_read_kernel_str: yes
  get_current_cgroup_id: yes
  send_signal: yes
  override_return: no
  get_boot_ns: yes
  dpath: yes

Kernel features
  Instruction limit: 1000000
  Loop support: yes
  btf (depends on Build:libbpf): no
  map batch (depends on Build:libbpf): no
  uprobe refcount (depends on Build:bcc bpf_attach_uprobe refcount): yes

Map types
  hash: yes
  percpu hash: yes
  array: yes
  percpu array: yes
  stack_trace: yes
  perf_event_array: yes

Probe types
  kprobe: yes
  tracepoint: yes
  perf_event: yes
  kfunc: yes
  iter:task: yes
  iter:task_file: yes
```

So we're losing map batches (never used), but more importantly btf features itself, so this stops working:
```
bpftrace -e 'BEGIN { printf("ok\n"); } kprobe:schedule { printf("test: %d\n", ((struct task_struct*) curtask)->tgid); exit() }'
Attaching 2 probes...
ok
test: 2502
```
```
bpftrace -e 'BEGIN { printf("ok\n"); } kprobe:schedule { printf("test: %d\n", ((struct task_struct*) curtask)->tgid); exit() }'
stdin:1:66-88: ERROR: Unknown struct/union: 'struct task_struct'
BEGIN { printf("ok\n"); } kprobe:schedule { printf("test: %d\n", ((struct task_struct*) curtask)->tgid); exit() }
                                                                 ~~~~~~~~~~~~~~~~~~~~~~
```

I think that's a quite important feature, so I'd rather keep bpftrace linked against bcc 0.23 for now...?
(and if we think it's important, I guess we just found a new test to add to nixos/tests/bpf.nix !)

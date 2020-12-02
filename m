From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.12.6 -> 1.13.0
Date: Wed, 02 Dec 2020 14:17:30 +0000
Message-ID: <105698.c737257293@nixpkgs.nixlore.dev>
In-Reply-To: <105698@nixpkgs.nixlore.dev>
References: <105698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105698#issuecomment-737257293
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is currently failing:

```
server # [   62.356255] .gitea-wrapped invoked oom-killer: gfp_mask=0x100cca(GFP_HIGHUSER_MOVABLE), order=0, oom_score_adj=0
server # [   62.358627] CPU: 0 PID: 1033 Comm: .gitea-wrapped Not tainted 5.4.80 #1-NixOS
server # [   62.360311] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS rel-1.13.0-48-gd9c812dda519-prebuilt.qemu.org 04/01/2014
server # [   62.363543] Call Trace:
server # [   62.364372]  dump_stack+0x66/0x90
server # [   62.365187]  dump_header+0x4a/0x1df
server # [   62.366036]  out_of_memory.cold+0xa/0x7e
server # [   62.366861]  __alloc_pages_slowpath+0xd0c/0xde0
server # [   62.367706]  __alloc_pages_nodemask+0x2cc/0x320
server # [   62.368663]  pagecache_get_page+0xb8/0x260
server # [   62.369598]  filemap_fault+0x434/0x8f0
server # [   62.370452]  ? alloc_set_pte+0x110/0x5b0
server # [   62.371577]  ? __switch_to_asm+0x34/0x70
server # [   62.372627]  ? filemap_map_pages+0x249/0x340
server # [   62.373596]  __do_fault+0x37/0x90
server # [   62.374411]  __handle_mm_fault+0xbf4/0x10f0
server # [   62.375366]  ? common_interrupt+0xa/0xf
server # [   62.376270]  handle_mm_fault+0xc4/0x1f0
server # [   62.377191]  do_user_addr_fault+0x1c4/0x440
server # [   62.378512]  async_page_fault+0x34/0x40
server # [   62.379527] RIP: 0033:0x43e340
server # [   62.380292] Code: Bad RIP value.
server # [   62.381513] RSP: 002b:00007f3538411cd0 EFLAGS: 00010202
server # [   62.382759] RAX: 0000000000000000 RBX: 000000c000001b00 RCX: 0000000000000001
server # [   62.384229] RDX: 000000000442d900 RSI: 0000000000000001 RDI: 0000000e4edf0683
server # [   62.385665] RBP: 00007f3538411ce8 R08: 0000000000000384 R09: 00007f3538411d18
server # [   62.387071] R10: 0000000000000000 R11: 0000000000000246 R12: 000000c000000900
server # [   62.389063] R13: 00007ffe7dca2eef R14: 0000000000000000 R15: 0000000000802000
server # [   62.390694] Mem-Info:
server # [   62.391163] active_anon:73797 inactive_anon:1136 isolated_anon:0
server # [   62.391163]  active_file:38 inactive_file:77 isolated_file:0
server # [   62.391163]  unevictable:0 dirty:0 writeback:0 unstable:0
server # [   62.391163]  slab_reclaimable:4205 slab_unreclaimable:4644
server # [   62.391163]  mapped:52 shmem:1222 pagetables:482 bounce:0
server # [   62.391163]  free:1178 free_pcp:0 free_cma:0
server # [   62.397291] Node 0 active_anon:295188kB inactive_anon:4544kB active_file:152kB inactive_file:308kB unevictable:0kB isolated(anon):0kB isolated(file):0kB mapped:208kB dirty:0kB writeback:0kB shmem:4888kB shmem_thp: 0kB shmem_pmdmapped: 0kB anon_thp: 0kB writeback_tmp:0kB unstable:0kB all_unreclaimable? no
server # [   62.403615] Node 0 DMA free:1404kB min:104kB low:128kB high:152kB active_anon:14260kB inactive_anon:0kB active_file:0kB inactive_file:0kB unevictable:0kB writepending:0kB present:15992kB managed:15908kB mlocked:0kB kernel_stack:0kB pagetables:32kB bounce:0kB free_pcp:0kB local_pcp:0kB free_cma:0kB
```

I think that this I've seen this in the past already. Currently checking if 2048 memorySize is sufficient.

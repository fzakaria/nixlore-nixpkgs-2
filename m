From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perf top` segfaults on start in perf_event__synthesize_bpf_events
Date: Sat, 23 Oct 2021 11:29:06 +0000
Message-ID: <104559.c950138423@nixpkgs.nixlore.dev>
In-Reply-To: <104559@nixpkgs.nixlore.dev>
References: <104559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104559#issuecomment-950138423
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale: still a problem on NixOS master (2021-10-23) with Linux 5.10.75-hardened1.

```
# perf top
perf: Segmentation fault
-------- backtrace --------
/run/current-system/sw/bin/perf[0x5cb4d4]
/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libc.so.6(+0x3bc0f)[0x622d04077c0f]
/run/current-system/sw/bin/perf(perf_event__synthesize_bpf_events+0x267)[0x5af4c7]
/run/current-system/sw/bin/perf(cmd_top+0x1ba7)[0x462d97]
/run/current-system/sw/bin/perf[0x4c9a68]
/run/current-system/sw/bin/perf(main+0x6ba)[0x437b0a]
/nix/store/mij848h2x5wiqkwhg027byvmf9x3gx7y-glibc-2.33-50/lib/libc.so.6(__libc_start_main+0xcf)[0x622d0406377f]
/run/current-system/sw/bin/perf(_start+0x29)[0x437d99]
```

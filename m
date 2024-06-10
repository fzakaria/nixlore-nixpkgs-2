From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Mon, 10 Jun 2024 18:24:59 +0000
Message-ID: <148535.c2159022102@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-2159022102
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm how is this supposed to work? I can't make bpftrace find kernel headers.  Tracing back the error message leads me to `get_kernel_dirs()` which we used to patch before this PR was merged
```
$ sudo bpftrace imds.bt
WARNING: Could not find kernel headers in  or . To specify a particular path to kernel headers, set the env variables BPFTRACE_KERNEL_SOURCE and, optionally, BPFTRACE_KERNEL_BUILD if the kernel was built in a different directory than its source. To create kernel headers run 'modprobe kheaders', which will createa tar file at /sys/kernel/kheaders.tar.xz
definitions.h:2:10: fatal error: 'net/sock.h' file not found
```
(Following bpf program):
```
#include <net/sock.h>

BEGIN
{
    printf("Tracing connections to 169.254.169.254:80... Hit Ctrl-C to end.\n");
}

kprobe:tcp_connect
{
    @target_ip = 0xFEA9FEA9; // 169.254.169.254 in hexadecimal
    $sock = (struct sock *)arg0;
    $daddr = $sock->__sk_common.skc_daddr;
    $dport = $sock->__sk_common.skc_dport;

    if ($daddr == @target_ip && $dport == 0x5000) // 80 in hexadecimal
    {
        @connections[pid, comm] += 1;
        printf("PID: %d, Process: %s, Connections: %d\n", pid, comm, @connections[pid, comm]);
    }
}
```

From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 01:49:23 +0000
Message-ID: <148535.c985944119@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-985944119
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My original version had missed the nixos programs.bcc.enable, so figured I might as well add a test for this.

Took me some time to figure right commands that would exit immediately (most probes just run indefinitely..), but I'm happy with the result (I can remove the print() statements if that's a problem, but when running manually I think it's nice to see)
```
(finished: must succeed: syscount -d 1, in 13.43 seconds)
clock_gettime                 6
Tracing syscalls, printing top 10... Ctrl+C to quit.
[01:45:29]
SYSCALL                   COUNT
bpf                           3
ioctl                         2
epoll_pwait                   2
sendmsg                       1
epoll_ctl                     1
close                         1
pselect6                      1

Detaching...

machine: must succeed: bpftrace -l
(finished: must succeed: bpftrace -l, in 2.27 seconds)
machine: must succeed: bpftrace -e 'BEGIN { print("ok"); exit(); }'
(finished: must succeed: bpftrace -e 'BEGIN { print("ok"); exit(); }', in 1.07 seconds)
Attaching 1 probe...
ok



machine: must succeed: bpftrace -e 'tracepoint:syscalls:sys_enter_* { print(probe); exit(); }'
(finished: must succeed: bpftrace -e 'tracepoint:syscalls:sys_enter_* { print(probe); exit(); }', in 1.05 seconds)
Attaching 336 probes...
tracepoint:syscalls:sys_enter_bpf



machine: must succeed: bpftrace -e 'kprobe:schedule { print(probe); exit() }'
(finished: must succeed: bpftrace -e 'kprobe:schedule { print(probe); exit() }', in 0.50 seconds)
Attaching 1 probe...
kprobe:schedule


```

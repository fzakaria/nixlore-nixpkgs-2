From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Tue, 11 Jun 2024 09:23:27 +0000
Message-ID: <148535.c2160224380@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-2160224380
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha.  I updated now to `0.20.4` on all my machines and it indeed works without the headers. However the pesky `WARNING` remains.

```
Jun 11 11:22:18 utm imdstrace-start[1360]: WARNING: Could not find kernel headers in  or . To specify a particular path to kernel headers, set the env variables BPFTRACE_KERNEL_SOURCE and, optionally, BPFTRACE_KERNEL_BUILD if the kernel was built in a different directory than its source. To create kernel headers run 'modprobe kheaders', which will create a tar file at /sys/kernel/kheaders.tar.xz
Jun 11 11:22:18 utm imdstrace-start[1361]: {"type": "attached_probes", "data": {"probes": 2}}
```

Also it's kinda annoying  because basically all examples in https://github.com/bpftrace/bpftrace/tree/master/tools include headers and non of them now work out of the box on NixOS. They all crash

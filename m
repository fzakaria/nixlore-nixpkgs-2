From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Wed, 01 Jun 2022 00:40:56 +0000
Message-ID: <175467.c1142888459@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1142888459
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm not really sure but after a couple of hours of installing nix, trying to compile bpftrace, adding swap, rebuilding bpftrace, rebuilding my custom kernel with kvm, running tests I could reproduce on my aarch64 board.

It turns out there really isn't DEBUG_BTF in the vm kernel:
```
$ zcat /proc/config.gz | grep BTF
CONFIG_VIDEO_SONY_BTF_MPX=m
CONFIG_PAHOLE_HAS_SPLIT_BTF=y
$ ls /sys/kernel/btf
ls: cannot access '/sys/kernel/btf': No such file or directory
$ uname -a
Linux machine 5.15.43 #1-NixOS SMP Wed May 25 12:42:07 UTC 2022 aarch64 GNU/Linux
$ ls -l /run/booted-system/kernel 
lrwxrwxrwx 1 root root 63 Jan  1  1970 /run/booted-system/kernel -> /nix/store/4ma75nl5x4jfjc0msdgwnhff5s02v1mn-linux-5.15.43/Image
```

I guess we probably can specify what kernel we want somehow rather than checking for BTF as I had initially suggested? I've never picked my kernel so I'm a bit clueless about this, and already spent too much of $work time on free time stuff so I'll leave the rest for later.

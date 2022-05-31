From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Tue, 31 May 2022 19:48:29 +0000
Message-ID: <175467.c1142577999@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1142577999
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd
aarch64 has also BTF support: 

```
$ zgrep DEBUG_INFO_BTF /proc/config.gz
CONFIG_DEBUG_INFO_BTF=y
$ uname -a
Linux yasmin 5.10.113 #1-NixOS SMP Wed Apr 27 11:53:58 UTC 2022 aarch64 GNU/Linux
```

And in 0.14.1 this also works:

```
$ sudo bpftrace -e 'kprobe:schedule { printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }'
Attaching 1 probe...
tgid: 1401669
```

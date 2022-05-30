From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf 0.7.0 -> 0.8.0, bpftrace: 0.14.1 -> 0.15.0
Date: Mon, 30 May 2022 23:46:37 +0000
Message-ID: <175467.c1141543465@nixpkgs.nixlore.dev>
In-Reply-To: <175467@nixpkgs.nixlore.dev>
References: <175467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175467#issuecomment-1141543465
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, ofborg failed on `bpftrace -e 'kprobe:schedule {     printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }'` but it works fine on x86_64

The error message (`stdin:1:42-64: ERROR: Unknown struct/union: 'struct task_struct'` makes me think BTF isn't configured, is there an easy way to check the config options for a foreign arch kernel? @Mic92 you might know?

If it's just BTF missing on the kernel we'd want to make the test conditional, e.g. `zgrep DEBUG_INFO_BTF=y /proc/config.gz` or something (/sys/kernel/btf/vmlinux presence perhaps?); but I'd like to make sure that's the case first.

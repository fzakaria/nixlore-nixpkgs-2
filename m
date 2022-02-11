From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.6.1 -> 0.7.0, bcc 0.23.0 -> 0.24.0
Date: Fri, 11 Feb 2022 11:38:26 +0000
Message-ID: <159173.c1036116122@nixpkgs.nixlore.dev>
In-Reply-To: <159173@nixpkgs.nixlore.dev>
References: <159173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159173#issuecomment-1036116122
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But OfBorg says that the test is syntactically broken:

ugh, thanks for catching this -- I was sure I had ran the test a couple of weeks ago but I obviously didn't... python doesn't like multilines with `"`, and it also interprets `\n` as real new lines, that doesn't work well sorry.
Fixed with a force push now, thanks!
```
vm-test-run-bpf> machine: must succeed: bpftrace -e 'kprobe:schedule {     printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }'
vm-test-run-bpf> (finished: must succeed: bpftrace -e 'kprobe:schedule {     printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }', in 0.67 seconds)
vm-test-run-bpf> Attaching 1 probe...
vm-test-run-bpf> tgid: 925
```

From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] libbpf 0.7.0 -> 0.8.1, bpftrace: 0.14.1 -> 0.15.0
Date: Tue, 27 Sep 2022 10:33:11 +0000
Message-ID: <193118.c1259307981@nixpkgs.nixlore.dev>
In-Reply-To: <193118@nixpkgs.nixlore.dev>
References: <193118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193118#issuecomment-1259307981
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine: must succeed: bpftrace -e 'kprobe:schedule {     printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }'
machine # stdin:1:42-64: ERROR: Unknown struct/union: 'struct task_struct'
machine # kprobe:schedule {     printf("tgid: %d", ((struct task_struct*) curtask)->tgid); exit() }
machine #                                          ~~~~~~~~~~~~~~~~~~~~~~
```

22.05 stable kernel doesn't have BTF? (didn't notice it wasn't done running when I reviewed 0.8.0)
That would also require to backport 47f9f047883996aa54defa9cda7ccd7e04df7901 if you care.

Well, I guess it's not a new problem with this PR so doesn't change my +1 :)

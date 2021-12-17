From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `perf top` segfaults on start in perf_event__synthesize_bpf_events
Date: Fri, 17 Dec 2021 01:53:18 +0000
Message-ID: <104559.c996364453@nixpkgs.nixlore.dev>
In-Reply-To: <104559@nixpkgs.nixlore.dev>
References: <104559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104559#issuecomment-996364453
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cause is the hardened profile's `kernel.kptr_restrict=2`, and the solution is to first

```bash
sysctl kernel.kptr_restrict=1
```

It's confusing that `linux/tools/perf/util/top.c` doesn't check this and instead just segfaults, but this seems like a purely upstream issue.

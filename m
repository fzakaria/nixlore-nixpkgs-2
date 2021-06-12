From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Sat, 12 Jun 2021 00:00:51 +0000
Message-ID: <126248.c859962835@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859962835
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like bash behaves no different than python or any other script. The only difference I'm noticing is that I don't see the shebang substitution happening. It seems to be implicit.

```shell
➜  /tmp bat bash-test
───────┬────────────────────────────────────────────────────────────────────────────────────────────
       │ File: bash-test
───────┼────────────────────────────────────────────────────────────────────────────────────────────
   1   │ #! /bin/bash
   2   │
   3   │ echo I am $0
───────┴────────────────────────────────────────────────────────────────────────────────────────────
➜  /tmp ./bash-test
I am ./bash-test
➜  /tmp strace -s512 -e execve -f bash -c 'exec -a NAME ./bash-test'
execve("/usr/bin/bash", ["bash", "-c", "exec -a NAME ./bash-test"], 0x7ffed81a9710 /* 49 vars */) = 0
execve("/tmp/bash-test", ["NAME"], 0x5654fc755720 /* 49 vars */) = 0
I am /tmp/bash-test
+++ exited with 0 +++
```

Interestingly the zeroth arguments gets skipped by `exeve` (I assume to mimic the behavior of other interpreted scripts):

```shell
➜  /tmp bat bash-test
───────┬────────────────────────────────────────────────────────────────────────────────────────────
       │ File: bash-test
───────┼────────────────────────────────────────────────────────────────────────────────────────────
   1   │ #! /bin/sh
   2   │
   3   │ echo I am $1
───────┴────────────────────────────────────────────────────────────────────────────────────────────
➜  /tmp strace -s512 -e execve -f bash -c 'exec -a NAME ./bash-test 8'
execve("/usr/bin/bash", ["bash", "-c", "exec -a NAME ./bash-test 8"], 0x7ffd5f8c0b70 /* 49 vars */) = 0
execve("/tmp/bash-test", ["NAME", "8"], 0x55ebf403f720 /* 49 vars */) = 0
I am 8
+++ exited with 0 +++
```

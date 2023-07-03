From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Mon, 03 Jul 2023 03:22:02 +0000
Message-ID: <213453.c1617164164@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1617164164
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir would you please try #241208?

I believe it fixes one of the two problems which caused this issue, and it includes #238154 which fixes the other one.  It works for me:

```
$ echo hello | /nix/store/h2z60m6gz0qmbch0dh9wjnmr2a66nmll-mbuffer-aarch64-unknown-linux-gnu-20230301/bin/mbuffer
hello
summary:  0.0 kiByte in  0.0sec - average of  0.0 kiB/s
```

BTW, this issue (cross-compile `mbuffer`, then run it under qemu) is a really valuable test case.  We really ought to add it to `pkgs/tests/cross` so Hydra will catch any regressions automatically.  Especially since the failure mode gives the user no error message to help them troubleshoot the problem!  `mbuffer` is a great candidate for this since it's one of those very rare non-C++ programs that uses advanced stack-unwinding features from pthreads.

From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: fix darwin tests
Date: Mon, 06 Mar 2023 12:33:56 +0000
Message-ID: <219793.c1456054303@nixpkgs.nixlore.dev>
In-Reply-To: <219793@nixpkgs.nixlore.dev>
References: <219793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219793#issuecomment-1456054303
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this necessary? Hydra did not report any failures: https://hydra.nixos.org/job/nixpkgs/trunk/ginkgo.x86_64-darwin

I didn't check hydra, but there are tests failing on my machine.
```
...
FAIL
FAIL    github.com/onsi/ginkgo/v2/internal/interrupt_handler    0.458s
FAIL
error: builder for '/nix/store/57jckcbdav77yhnz10b24cqs1hhlxkd0-ginkgo-2.8.4.drv' failed with exit code 1;
       last 25 log lines:
       >               Syscall: "bind",
       >               Err: <syscall.Errno>0x1,
       >           },
       >       }
       >       listen tcp 127.0.0.1:0: bind: operation not permitted
       >   occurred
       >   In [BeforeEach] at: /private/tmp/nix-build-ginkgo-2.8.4.drv-0/source/internal/test_helpers/set_up_server.go:12 @ 03/06/23 12:30:24.767
...
```
Maybe this is related to `sandbox=true` on darwin?

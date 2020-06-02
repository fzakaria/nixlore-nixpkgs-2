From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_13: 1.13.11 -> 1.13.12
Date: Tue, 02 Jun 2020 13:49:08 +0000
Message-ID: <89333.c637555672@nixpkgs.nixlore.dev>
In-Reply-To: <89333@nixpkgs.nixlore.dev>
References: <89333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89333#issuecomment-637555672
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I get following build failure on Ubuntu 18.04 (x86-64) using ``nix-review pr 89333``:
Looks similar issue to #89334 failure on OfBorg aarch64.

```bash
code 1; last 10 log lines:
  ok       cmd/link        6.427s
  ok     cmd/link/internal/ld    2.493s
  ok     cmd/link/internal/sym   0.031s
  ok     cmd/nm  5.123s
  ok     cmd/objdump     3.774s
  ok     cmd/pack        2.343s
  ok     cmd/trace       0.044s
  ok     cmd/vet 7.083s
  FAIL
  2020/06/02 13:18:28 Failed: exit status 1
cannot build derivation '/nix/store/1945w6li2vqcvp2s3mbiy4qzjqk2p8hb-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 10 copied (287.6 MiB), 46.8 MiB DL]
error: build of '/nix/store/1945w6li2vqcvp2s3mbiy4qzjqk2p8hb-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/89333
1 package failed to build:
go_1_13
```

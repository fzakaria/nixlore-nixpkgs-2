From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] lib/tests/triples.nix: add test suite and fix our parser so it passes
Date: Wed, 28 Jun 2023 04:42:29 +0000
Message-ID: <235230.c1610717215@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230#issuecomment-1610717215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could instead modify GNU Config to accept that too

:+1:

> Email is https://lists.gnu.org/archive/html/config-patches/2023-06/msg00005.html

The true test of this PR will be when your `gnu-config` patch gets merged and the version bump of `pkgs.gnu-config` causes a test failure (which tells us to update the test!)

> This, and the "empty string" ones also look to me like GNU config bugs, it would be good to fix those too.

Probably.  To cover the most vexing cases that @sternenseemann found in NixOS/nixpkgs#165836:

1. If `gnu-config` already accepts `${cpu}-${kernel}-{environment}` then it must also accept `${cpu}-unknown-${kernel}-{environment}`
2. If `gnu-config` already accepts `${cpu}-${vendor}-{environment}` (and parses it as a kernel-less triple) then it must also accept `${cpu}-${vendor}-none-{environment}`

~If `gnu-config` made these two changes, then nixpkgs could establish a policy of not allowing empty-string coordinates.  A bunch of nixpkgs platforms would have to change their triples (darwin mostly), but it would be a one-time change.  And then we could drop all the code that deals with `vendors.""` and `kernels.""`.~  Actually I'm not sure about this anymore.  A lot of embedded stuff has hardcoded triples in it... `pkgs.arm-embedded-gcc`, and the reverse-engineered `vc4-elf` stuff for the Raspberry Pi.

~Although there is a (multi-year) path to eliminating empty-string coordinates from nixpkgs,~ I don't think they can ever really be eliminated from `gnu-config`.  In order to truly eliminate the "empty string" triples from `gnu-config` it would have to *change* the canonicalization of `${cpu}-${kernel}-{environment}` so that

```
# before change
$ config.sub riscv64-none-elf
riscv64-none-elf

# after change
$ config.sub riscv64-none-elf
riscv64-unknown-none-elf
```

... but I'm uneasy about foisting that kind of change on people who are already using these triples.  It might even be against `gnu-config`'s policies (which would be sensible).

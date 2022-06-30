From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: make riscv{32,64}-embedded soft-float by default
Date: Thu, 30 Jun 2022 07:51:51 +0000
Message-ID: <178140.c1170887530@nixpkgs.nixlore.dev>
In-Reply-To: <178140@nixpkgs.nixlore.dev>
References: <178140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178140#issuecomment-1170887530
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the (possible) proliferation of all sorts of embedded targets with soft-float/`f`/`fd` and even `zfinx`, IMHO we should expect the user to specify `arch` and `abi` instead of juggling with multilib.

However if there's an easier way to handle building both soft-float and hard-float with the same `buildPackages.gcc` I'd take that.

For `lib.systems.examples`, I don't have a strong opinion on this, but if I had to pick defaults to put in `lib.systems.examples` I'd do:

- `riscv32-embedded`: `rv32imac` `ilp32` (I think there are chips with this?)
- `riscv32-embedded-hardfloat`: `rv32imafc` `ilp32f` (WCH QingkeV4 and SiFive E2)
- `riscv64-embedded`: `rv64imac` `lp64` (SiFive S7)
- `riscv64-embedded-hardfloat`: `rv64gc` `lp64d` (RTOS on a Linux-capable processor maybe)

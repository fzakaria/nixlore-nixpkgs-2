From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: make riscv{32,64}-embedded soft-float by default
Date: Sun, 12 Feb 2023 19:07:48 +0000
Message-ID: <178140.c1427109059@nixpkgs.nixlore.dev>
In-Reply-To: <178140@nixpkgs.nixlore.dev>
References: <178140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178140#issuecomment-1427109059
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever: I agree with your comment. Unfortunately, I have not yet figured out a way to get the toolchains to work with both hardfloat and softfloat targets and use the appropriate `libgcc`s (which seems to be the only architecture-defined part which can't be influenced at runtime with RISC-V compilers, right?). Your default `march` and `mabi` specs for `riscv{32,64}-embedded{,-hardfloat}` targets do make sense to me.

In the meantime, we no longer ship an `rv32i` target in Tock and hence this problem has vanished for me right now. I'd like to improve our toolchain situation to have things just work(TM), including things like newlib & SSP support (if anyone is interested, [here's](https://github.com/tock/libtock-c/pull/318/files) the mess of flags I needed to smash together to get that to work). However, I currently don't have the capacity to took into these things more in depth. If someone else wants to pick this back up in the meantime, feel free!

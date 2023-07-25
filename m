From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: big closure size of gdb due to multitarget
Date: Tue, 25 Jul 2023 18:17:14 +0000
Message-ID: <203962.c1650317521@nixpkgs.nixlore.dev>
In-Reply-To: <203962@nixpkgs.nixlore.dev>
References: <203962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203962#issuecomment-1650317521
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds fine to me. I don't have a strong opinion. I occasionally use `gdb` against `qemu` and most of the time doing native poking.

Some thoughts:
Pros: single target match single-target `binutils` (for making `gdb` leaner).
Cons: it feels like 800MB is not a lot given that `dwarffs` is effectively a requirement to fetch symbols from hydra. And those are usually huge (for keeping `gdb` as is). Compressed NAR is probably a lot smaller, might be worthwile comparing compressed single/multi.

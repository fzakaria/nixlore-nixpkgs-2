From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: create dummy crtstuff on loongarch64
Date: Fri, 13 Oct 2023 07:09:32 +0000
Message-ID: <258032.c1761017076@nixpkgs.nixlore.dev>
In-Reply-To: <258032@nixpkgs.nixlore.dev>
References: <258032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258032#issuecomment-1761017076
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi, would you like to have a look?

I'm afraid I can't comment on the fix's usefullness. If it works for you then yay!

`nixpkgs` degraded quite a bit in ability to cross-commpile even simple linux-targeting toolchains after https://github.com/NixOS/nixpkgs/pull/238154 and https://github.com/NixOS/nixpkgs/pull/241206 and regressions after an obvious (to me) breakage are still not fixed.

After those it's very hard to reason about `pre-libc` `gcc` in `nixpkgs`. It differs from what upstream expects and what other distributions expect from the bootstrap.

Maybe reviewers of the changes above or `gcc` maintainers can help you to review it.

If it helps I can re-iterate what an usual expectation is for `gcc` cross-build:

1. `cross-binutils` is built (no `c++` or `c` sipport on target)
2. `cross-gcc` is built (no `libc or shared library support on target, `libgcc.a` provides only `gcc` primitives and does not implement external unwinder)
3. target `glibc` is built (no `c++` support on target)
4. `cross-gcc` is built with full support for shared libraries (we have `glibc` crt to do it)
5. target `glibc` is built (`c++` and unwinder support for target)

I can reason about `[4.]` state of `gcc` built. But `nixpkgs` (AFAIU) does something very different and confuses `gcc` around detection of various target features like global constructor support.

It would be nice to compare `config.log` you get from your fix and the hypothetical `[2.]` and `[.4]` builds. Maybe they are close enough.

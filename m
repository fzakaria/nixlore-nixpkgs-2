From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Wed, 29 Jun 2022 22:29:39 +0000
Message-ID: <170857.c1170558348@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1170558348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I noticed that `stdenv` builds a somewhat Frankensteined compiler... `gcc` is compiled by itself (using the stage1/stage2 thing that it does as part of its internal bootstrap), but the final (stage2) gcc gets linked against a `libgmp`, `libmpc`, `libisl`, and `libmpfr` that were compiled by the _bootstrap-tools' compiler_.

This didn't sit well with me, but until now I couldn't articulate why.

> wouldn't expect issues from some parts being built by a bit older compiler.

I think I found two examples:

1. The current situation prevents you from using the bootstrap-tools from the 32-bit version of an architecture to bootstrap a 64-bit stdenv on a machine that can execute both 32-bit and 64-bit code.  The bootstrap process will attempt to link 32-bit `lib{gmp,mpc,isl,mpfr}` into the final 64-bit gcc.

Some people will undoubtedly say "oh, 32-bit is so unmodern, nobody cares about that ancient stuff".  But:

2. The same situation comes up with ABIs: both x86 and MIPS have a Knuthian "64-bit integers with 32-bit pointers" ABI.  Neither is an earlier/later "version of" the other (like with the powerpc long-double stuff), and neither is strictly-superior/inferior-to the other (so you can't assume one will "kill off" the other at some point).

In both the 32/64-bit case and the ABI case you can always bootstrap a complete nixpkgs using the bootstrap-files you have (e.g. bootstrap a complete 32-bit nixpkgs on a 64-bit processor) and then use that to "cross-compile" your own (e.g. 64-bit) bootstrap-files.  So it isn't a major problem.  But it is a reason to prefer having the stage2 gcc be compiled entirely by the stage1 gcc, if it were easy to do that.  Right now it probably isn't easy.

Edit, 2022-Jul-20: @trofi found another one: https://github.com/NixOS/nixpkgs/pull/181943#discussion_r926144718

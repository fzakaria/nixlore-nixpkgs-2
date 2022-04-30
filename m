From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Sat, 30 Apr 2022 09:52:30 +0000
Message-ID: <170857.c1113960020@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1113960020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything rebuilt, and I'm running it now.

The only catch is that `glibc` doesn't want to let itself be built by a compiler that was built using either `--without-long-double-128` or `--with-long-double-64`.  So I was able to build everything because stdenv uses the `bootstrap-tools`'s compiler (rather than its own compiler) to build `glibc`.  But I can't rebuild the bootstrap-files.

Other than that, it works.

It may take me a while to resolve the glibc issue.

Also, I noticed that `stdenv` builds a somewhat Frankensteined compiler... `gcc` is compiled by itself (using the stage1/stage2 thing that it does as part of its internal bootstrap), but the final (stage2) gcc gets linked against a `libgmp`, `libmpc`, `libisl`, and `libmpfr` that were compiled by the *bootstrap-tools' compiler*.

Has there been any effort put into splitting gcc's two-step bootstrap into two separate derivations?  Its build machinery has support for that (`--disable-bootstrap`).  Then we could build gmp/mpc/isl/mpfr using `gcc-stage1` and provide *those* to `gcc-stage2` to get a uniformly self-compiled compiler.  This would probably be an additional "stage" in `pkgs/stdenv/linux/default.nix`, but the only additional compilation would be one extra recompile of gmp/mpc/isl/mpfr (all of them very quick).  In particular, there shouldn't be any extra recompilations of gcc.

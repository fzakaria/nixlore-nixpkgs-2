From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 19:15:24 +0000
Message-ID: <181802.c1186592020@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186592020
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `-lssp_nonshared` is a part of gcc's libssp as well. I would expect it not to be needed either.
> 
> Then what do you think is the cause of [the link failure](https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1101878873)?

> /nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mpfr-gmp.o):(.toc+0x8): undefined reference to `__stack_chk_guard'

I think it's a sign of `gcc` used to build `mpfr` was incorrectly configured to rely on `libssp` instead of using `gcc`'s codegen and libc's helper. Do you have a full `build.log` of that `gcc` by chance? I'm specifically interested in `AC_CACHE_CHECK(__stack_chk_fail in target C library,` check report of `gcc`'s `config.log`.

I suspect it's only a matter of building `gcc` with `gcc_cv_libc_provides_ssp=yes` (explicit `--disable-libssp` flag). My guess is that `gcc` was configured without `libc` headers presence (explicit `--disable-libssp` flag is needed). Not sure if it's bootstrap-tools `gcc` or an early `gcc`.

Does current `nixpkgs` `master` fail as is on bootstrap? I'm currently building `nix build -f. lv --arg localSystem '{ config = "powerpc64le-linux"; }'` to have something to debug locally, but it will take a few hours if think don't break earlier.

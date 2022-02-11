From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap linux mixes crt1 from bootstrap libc and libc.so.6 from new libc, sometimes fails linking
Date: Fri, 11 Feb 2022 09:03:10 +0000
Message-ID: <158042.c1035998854@nixpkgs.nixlore.dev>
In-Reply-To: <158042@nixpkgs.nixlore.dev>
References: <158042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158042#issuecomment-1035998854
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How I understand the breakage:

1. WRT libraries `stdenv` consists of `libc-so+crt`, `cc-libs+crt`, `gmp-mpc-mpfr-libs-so` components (and search paths to them)
2. Initial `stdenv` consists of prebuild `bootstrapTools` for all 3 components.
3. There are a few intermediate `stdenv` states during bootstrap to gradually switch from `bootstrapTools` prebuilts to `nixpkgs`-provided packages: https://github.com/NixOS/nixpkgs/blob/a5851f18c5c87348d86b36741290201eb43258ac/pkgs/stdenv/linux/default.nix#L137-L430
4. each next `stdenv` stage tries to change only one aspect of `cc-libs/libc-so/cc-libs/gmp-mpc-mpfr-libs-so` by tweaking `-B/-L/-rpath` flags.

The problem is that initial `bootstrapTools` archive has both `libc-so+crt` and `cc-libs` conflated into `${bootstrapTools}/lib`. This makes it hard to swap just `libc-so+crt` out if `${bootstrapTools}/lib` is already the first in the `-L/-B` search path: it always pulls both `libc-so+crt` and `cc-libs+crt`.

My understanding of the bootstrap sequence:
- stage0: use `libc-so+crt`, `cc-libs+crt`, `other-libs-so` from bootstrap
- stage2: build `libc-so+crt`
- stage3: build `gmp-mpc-mpfr-libs-so`
- stage4: build `cc-libs+crt`

I think if we were to unconflate all 3 paths early by splitting `bootstrapTools` into 3 sets of directories it would be easier to reason about the swapping effect of the components.

Otherwise we can try to fix and maintain `-L` and `-B` order to always follow:
- `-L/-B libc-so+crt`
- `-L/-B gmp-mpc-mpfr-libs-so`
- `-L/-B cc-libs+crt`
It sounds fragile to maintain across all the `nix-support/libc-cflags` / `nix-support/libc-crt1-cflags` / `nix-support/cc-cflags-before`

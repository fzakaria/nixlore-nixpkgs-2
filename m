From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bear` does not work on Ubuntu 20.04
Date: Sat, 06 Aug 2022 01:26:19 +0000
Message-ID: <185137.c1207118527@nixpkgs.nixlore.dev>
In-Reply-To: <185137@nixpkgs.nixlore.dev>
References: <185137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185137#issuecomment-1207118527
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use `bear` on Ubuntu 20.04 every day. I would say the problem here is almost certainly that you aren't using a multi-user version of Nix (the `sandbox` line from `nix-info` is *very* misleading here, because the sandbox doesn't exist without the nix daemon running).

The design of Nix means that the `bear` executable will *always* directly link to `libc.so.6` with an absolute path, so no ambiguity is possible and no glibc conflicts are possible; the version of glibc on the host machine should never be relevant, I probably have 10 versions on my Ubuntu machine. So what happened &mdash; I'm guessing &mdash; is that you installed bear, had a cache miss on the channel (maybe a hotfix was being applied to some dependency), so bear was compiled from source; due to the impurity of the host environment not being sandboxed away, some wires got crossed somewhere, and the linker got confused, and now you have packages that are trying to dynamically link both `/nix/store/..` artifacts and `/usr/lib` artifacts in the same address space. This causes the sand castle to fall.

Check `ldd $(which bear)`, which should show you some output like this (from my own terminal)
```
        linux-vdso.so.1 (0x00007ffdb03b6000)
        libspdlog.so.1 => /nix/store/mn62m2569p2cq70xbmn4yng37g2pp7yk-spdlog-1.10.0/lib/libspdlog.so.1 (0x00007fcf2078b000)
        libfmt.so.8 => /nix/store/ys7pnszly9y7ry2basbflfc07cqrfixm-fmt-8.1.1/lib/libfmt.so.8 (0x00007fcf20767000)
        libstdc++.so.6 => /nix/store/k2a429wpxgfwp4jaacl9iaqw4kxqjaxa-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007fcf20400000)
        libgcc_s.so.1 => /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libgcc_s.so.1 (0x00007fcf2074d000)
        libc.so.6 => /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libc.so.6 (0x00007fcf20000000)
        /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/ld-linux-x86-64.so.2 => /nix/store/f3qlm2873bxlhxns4lrmrinvbzn933pj-glibc-2.34-210/lib64/ld-linux-x86-64.so.2 (0x00007fcf20810000)
        libm.so.6 => /nix/store/7fz6dhhriwv6n4kdg05qi8cwf7mfqza9-glibc-2.35-163/lib/libm.so.6 (0x00007fcf2066b000)
```
If this doesn't look right, then everything is wrong, and your version of `bear` is certainly broken.

You can *probably* work around this in the immediate term by doing
```
$ nix copy /nix/store/aflg74szpapqndv5vlyi5k26n4mq3z6x-bear-3.0.20 --from https://cache.nixos.org
$ nix-env -i /nix/store/aflg74szpapqndv5vlyi5k26n4mq3z6x-bear-3.0.20
```
which will overwrite the version of `bear` in your nix profile with a working version from upstream Nixpkgs that was compiled correctly (taken a random snapshot of `nixpkgs-unstable`.) But this is a bandaid.

Frankly it is my opinion single-user mode Nix is _fundamentally broken_ for compiling any non-trivial Nixpkgs package, and most other scenarios too. If at all possible I'd suggest you wipe your installation and re-install nix with the multi-user installer (`sh <(curl -L https://nixos.org/nix/install) --daemon`). This will work just perfectly on Ubuntu 20.04 and many mysterious problems will go away as a result.

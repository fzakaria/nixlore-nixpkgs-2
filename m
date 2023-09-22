From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: fix cross-compilation
Date: Fri, 22 Sep 2023 06:07:42 +0000
Message-ID: <104778.c1730851642@nixpkgs.nixlore.dev>
In-Reply-To: <104778@nixpkgs.nixlore.dev>
References: <104778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104778#issuecomment-1730851642
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `libtool` with `-mode=link` fail with `gcc: command not found`

```
gforth-aarch64-unknown-linux-gnu> libtool --tag=CC --mode=link aarch64-unknown-linux-gnu-gcc -version-info 0:8:0 -rpath /nix/store/gysnrlq4b5wcs2cbx5wznwvxs5gl6s1n-gforth-aarch64-unknown-linux-gnu-0.7.9_20230518/lib  -pthread  libengine-ll.lo libengine2-ll.lo libmain-ll.lo libio.lo libsignals.lo libsupport-ll.lo libarm64-cacheflush.lo libmemcmp.lo libfnmatch.lo -ldl -lrt -lm   -o libgforth-ll.la
gforth-aarch64-unknown-linux-gnu> libtool: link: gcc -shared  -fPIC -DPIC  .libs/libengine-ll.o .libs/libengine2-ll.o .libs/libmain-ll.o .libs/libio.o .libs/libsignals.o .libs/libsupport-ll.o .libs/libarm64-cacheflush.o .libs/libmemcmp.o .libs/libfnmatch.o   -ldl -lrt -lm    -pthread -Wl,-soname -Wl,libgforth-ll.so.0 -o .libs/libgforth-ll.so.0.0.8
gforth-aarch64-unknown-linux-gnu> /nix/store/nxz0vkhska9x8r74kn8ahz032w5qhd5r-libtool-2.4.7/bin/libtool: line 10840: gcc: command not found
```

`-mode=compile` work and use the correct CC

`pkgsCross.aarch64-multiplatform.gforth`

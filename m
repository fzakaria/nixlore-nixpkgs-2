From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.wayland does not compile
Date: Wed, 21 Jul 2021 09:17:08 +0000
Message-ID: <103193.c884031137@nixpkgs.nixlore.dev>
In-Reply-To: <103193@nixpkgs.nixlore.dev>
References: <103193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103193#issuecomment-884031137
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still does not compile, although the error changed. It now complains about ``multiple definition of epoll_create1``;

> error: builder for '/nix/store/x0ijzzxpsg76g6h4pnbc37i9l4dn138b-wayland-static-x86_64-unknown-linux-musl-1.19.0.drv' failed with exit code 1;
       last 10 log lines:
       > building
       > build flags: -j8 -l8
       > [73/86] Linking target tests/os-wrappers-testeue-test.c.o[Ky meson to capture output).c.o
       > FAILED: tests/os-wrappers-test
       > x86_64-unknown-linux-musl-gcc  -o tests/os-wrappers-test tests/os-wrappers-test.p/os-wrappers-test.c.o -Wl,--as-needed -Wl,--no-undefined -Wl,--start-group tests/libtest-runner.a src/libwayland-util.a src/libwayland-private.a src/libwayland-client.a src/libwayland-server.a -pthread -ldl /nix/store/zmsp30i4i7pz9i3js1kfb0pd3an3z6yh-libffi-3.3-x86_64-unknown-linux-musl/lib/../lib64/libffi.a -lm -Wl,--end-group
       > /nix/store/gb7i66fpxcpyy2f3csha360b5sw6pc3c-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/mkd3yc1qgkq35xpjy367p4l9zwa11bcn-musl-static-x86_64-unknown-linux-musl-1.2.2/lib/libc.a(epoll.lo): in function `epoll_create1':
       > (.text.epoll_create1+0x0): multiple definition of `epoll_create1'; tests/os-wrappers-test.p/os-wrappers-test.c.o:/build/wayland-1.19.0/build/../tests/os-wrappers-test.c:120: first defined here
       > collect2: error: ld returned 1 exit status
       > [80/86] Compiling C object src/wayland-scanner.p/scanner.c.od-server.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/x0ijzzxpsg76g6h4pnbc37i9l4dn138b-wayland-static-x86_64-unknown-linux-musl-1.19.0.drv'.

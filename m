From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Tue, 30 May 2023 08:11:52 +0000
Message-ID: <160802.c1567970668@nixpkgs.nixlore.dev>
In-Reply-To: <160802@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#issuecomment-1567970668
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building coreutils for aarch64-linux on x86_64-linux with it, all tests pass except for `test-free` where it segfaults the tests become stuck

It is an memory allocation failure inside QEMU. I do not think it is an issue of packaging or musl-libc.

The test in located at `gnulib-tests/test-free.c`. It intentionally spams `mmap` until failure, in order to test a behavior under `munmap`-failure situation, and simply leaks them. The test returns from `main` successfully, but makes QEMU fail an allocation later when caching the JIT-ted code. If manually run the test, you can see a prompt like `riscv64-linux: GLib: ../glib/gmem.c:136: failed to allocate 40 bytes` before freezing.

It is [also intentional](https://bugzilla.gnome.org/show_bug.cgi?id=674446) that allocation failure in glib causes a infinite `for(;;);`, though in docs it says "the program is terminated" in case of OOM. The allocation failure point is [here](https://gitlab.gnome.org/GNOME/glib/-/blob/2.76.3/glib/gmem.c?ref_type=tags#L168), and the `g_error` definition is [here](https://gitlab.gnome.org/GNOME/glib/-/blob/2.76.3/glib/gmessages.h?ref_type=tags#L317).

Backtrace
```
#0  0x000000000057bf92 in g_malloc ()
#1  0x0000000000594fca in g_tree_insert_internal ()
#2  0x000000000049d800 in tcg_tb_insert ()
#3  0x00000000004e87a2 in tb_gen_code ()
#4  0x00000000004e2eee in cpu_exec_loop.constprop ()
#5  0x00000000004e3125 in cpu_exec_setjmp.isra ()
#6  0x00000000004e3688 in cpu_exec ()
#7  0x00000000004094a0 in cpu_loop ()
#8  0x0000000000401886 in main ()
```

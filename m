From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu.plugins: init at 6.2.0
Date: Sun, 27 Mar 2022 07:52:45 +0000
Message-ID: <165762.c1079875551@nixpkgs.nixlore.dev>
In-Reply-To: <165762@nixpkgs.nixlore.dev>
References: <165762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165762#issuecomment-1079875551
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @risicle  On macos 10.15:
> 
> ```
> builder for '/nix/store/ajrkvkfwqw6z4nkww2m5c3yxcbx1jwr6-qemu-6.2.0.drv' failed with exit code 2; last 10 log lines:
>   [6737/6738] Linking target tests/qtest/test-x86-cpuid-compat
>   [6738/6738] Linking target tests/qtest/rtas-test
>   /nix/store/8588rrhd0g7r3k7rf2x22m0l0ffg4xkk-ninja-1.10.2/bin/ninja  build.ninja && touch build.ninja.stamp
>   ninja: no work to do.
>   /nix/store/5sr2zsj8gm3a7jigjl0biqs62rsik5jv-meson-0.60.3/bin/meson introspect --targets --tests --benchmarks | /nix/store/3j4k5ja8zpr7v5xiyfgjwjb8qnl4iycv-python3-3.9.10/bin/python3 -B scripts/mtest2make.py > Makefile.mtest
>     BUILD   example plugins
>   ld: unknown option: -soname
>   clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
>   make[1]: *** [Makefile:39: libexeclog.so] Error 1
>   make: *** [Makefile:173: plugins] Error 2
> ```

My bad, I should have realized that QEMU plugins Makefile does not support Darwin. It should now work as I added conditions on `stdenv.isLinux`.

From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsBuildBuild.pkgsi686Linux in pkgsCross is build for cross platform
Date: Tue, 03 Dec 2024 18:26:48 +0000
Message-ID: <212494.c2515294588@nixpkgs.nixlore.dev>
In-Reply-To: <212494@nixpkgs.nixlore.dev>
References: <212494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-2515294588
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther yep those look better, but the derivation @Cynerd wants is still not compiling (with their workaround reverted). Not sure why though, all 3 platforms seem fine, yet arm is still sneaking in somewhere

```shell
$ git checkout eb5a92b773db407046e7481c594d2fcba5aa31a3
$ git revert adfac122cd6a669c65dcf5a7d51544d9c122b977
$ nix eval .#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.buildPackages.pkgsi686Linux.buildPlatform.system
"x86_64-linux"
$ nix eval .#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.buildPackages.pkgsi686Linux.hostPlatform.system
"i686-linux"
$ nix eval .#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.buildPackages.pkgsi686Linux.targetPlatform.system
"i686-linux"
$ nix build .#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.buildPackages.glibc_multi.out
error: builder for '/nix/store/dyaqx9i9c9zbggl7icf23xsakk4ww9h8-i686-unknown-linux-gnu-nolibc-gcc-13.3.0.drv' failed with exit code 2;
       last 25 log lines:
       > checking whether fwrite_unlocked is declared... yes
       > checking whether getchar_unlocked is declared... yes
       > checking whether getc_unlocked is declared... yes
       > checking whether putchar_unlocked is declared... yes
       > checking whether putc_unlocked is declared... yes
       > checking whether getrlimit is declared... yes
       > checking whether setrlimit is declared... yes
       > checking whether getrusage is declared... yes
       > checking whether mallinfo is declared... yes
       > checking whether mallinfo2 is declared... yes
       > checking whether ldgetname is declared... no
       > checking whether times is declared... yes
       > checking whether sigaltstack is declared... yes
       > checking for struct tms... yes
       > checking for clock_t... yes
       > checking for F_SETLKW... yes
       > checking for O_CLOEXEC... yes
       > checking for fcntl.h... (cached) yes
       > checking whether O_NONBLOCK is declared... yes
       > checking for AF_UNIX... yes
       > checking for AF_INET6... yes
       > checking for _LK_LOCK... no
       > checking if mkdir takes one argument... no
       > Unknown CPU given in --with-arch=armv6kz.
       > make: *** [Makefile:4544: configure-gcc] Error 1
       For full logs, run 'nix log /nix/store/dyaqx9i9c9zbggl7icf23xsakk4ww9h8-i686-unknown-linux-gnu-nolibc-gcc-13.3.0.drv'.
error: 1 dependencies of derivation '/nix/store/dy7fwhipjcf4rkzpp5ia96855b3qwzkk-i686-unknown-linux-gnu-nolibc-gcc-wrapper-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4cxd0w2vd164b4r3m45fbddb07sar5hv-libgcc-i686-unknown-linux-gnu-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/72p2bvj3jalgk2ffjlwwjh8mhmciabxb-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gfv8cfiwpld8i7qrmw1ijxxnajzd6207-glibc-i686-unknown-linux-gnu-2.39-52.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lnkg5jjz0dyshjrgk0hraj5pmkl3pdqg-glibc-multi-2.39-52.drv' failed to build
```

From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riscv gcc refuses to evaluate for riscv64-embedded
Date: Thu, 22 Apr 2021 18:11:19 +0000
Message-ID: <120240.c825074633@nixpkgs.nixlore.dev>
In-Reply-To: <120240@nixpkgs.nixlore.dev>
References: <120240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120240#issuecomment-825074633
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate a bit more: when I say "go ahead with the unsupported builds", this happens:
```
copying path '/nix/store/kxv4zhh84r9mdvqwfy8xgqlg8agcb73w-riscv64-none-elf-stage-final-gcc-debug-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rrzja19jbqxbfryp2zchb2ma5h041rxh-zlib-1.2.11.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/dchpqxvdxd78900cpdx1xs8rfyhwvdnh-riscv64-none-elf-stage-final-gcc-debug-wrapper-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dgdz2gcpzwigsyc1fc699kb3mq993iji-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/6clw04fpmf82imn9wiqwmmmlg78kib87-gmp-6.2.1-riscv64-none-elf.drv'...
building '/nix/store/9c9xp09aiflc1hxby913d4kwwvk348f2-libelf-0.8.13-riscv64-none-elf.drv'...
building '/nix/store/bqbd25xs9rfjbhcybypcqjqms86cazf3-isl-0.20-riscv64-none-elf.drv'...
building '/nix/store/zavlckvgcm11q77gy5kcxlgaarb77gzh-libiconv-1.16-riscv64-none-elf.drv'...
builder for '/nix/store/zavlckvgcm11q77gy5kcxlgaarb77gzh-libiconv-1.16-riscv64-none-elf.drv' failed with exit code 2; last 10 log lines:
  riscv64-none-elf-gcc -DHAVE_CONFIG_H -DEXEEXT=\"\" -I. -I.. -I../lib  -DDEPENDS_ON_LIBICONV=1 -DDEPENDS_ON_LIBINTL=1   -g -O2 -c -o getprogname.o getprogname.c
  getprogname.c: In function 'getprogname':
  getprogname.c:248:4: error: #error "getprogname module not ported to this OS"
    248 | #  error "getprogname module not ported to this OS"
        |    ^~~~~
  make[2]: *** [Makefile:1180: getprogname.o] Error 1
  make[2]: Leaving directory '/build/libiconv-1.16/srclib'
  make[1]: *** [Makefile:1125: all] Error 2
  make[1]: Leaving directory '/build/libiconv-1.16/srclib'
  make: *** [Makefile:34: all] Error 2
cannot build derivation '/nix/store/ak0g36x1y40jl5430nb0yschhsmkplxz-coreutils-8.32-riscv64-none-elf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ai8qdwrna3w580qimw59xh1lvcbllwzq-gettext-0.21-riscv64-none-elf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aw5xw6arka5bxdnwmpg4l31n9a1dr6h7-gnugrep-3.6-riscv64-none-elf.drv': 1 dependencies couldn't be built
building '/nix/store/5yvn5dr4qhpkppjgik5jswsgq0mqxvd1-mpfr-4.1.0-riscv64-none-elf.drv'...
cannot build derivation '/nix/store/3jaa6h5265n6kb305qpskdipfzd01ybv-gcc-debug-wrapper-10.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0hlpn6dbhq84n1wsx9bh4m0fja5v6q2d-nix-shell-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0hlpn6dbhq84n1wsx9bh4m0fja5v6q2d-nix-shell-env.drv' failed```

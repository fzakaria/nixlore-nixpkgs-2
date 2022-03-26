From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spike: 1.0.0 -> 1.1.0
Date: Sat, 26 Mar 2022 16:54:46 +0000
Message-ID: <165854.c1079732102@nixpkgs.nixlore.dev>
In-Reply-To: <165854@nixpkgs.nixlore.dev>
References: <165854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165854#issuecomment-1079732102
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

riscv64-embedded.hello cann't be build , so I write a simple hello.c to test
https://hydra.nixos.org/build/170650576 
https://hydra.nixos.org/build/170709531
```bash
rewine@nixos /data [1]> nix build nixpkgs#pkgsCross.riscv64-embedded.hello
error: builder for '/nix/store/zhj0yn2brnzqwsy3dxj0m592xdb5xjqk-hello-riscv64-none-elf-2.12.drv' failed with exit code 2;
       last 10 log lines:
       > riscv64-none-elf-gcc -DLOCALEDIR=\"/nix/store/sf4j324myg29sgrydvxg9zhfjvxq45cb-hello-riscv64-none-elf-2.12/share/locale\" -DHAVE_CONFIG_H -I.  -Ilib -I./lib -Isrc -I./src   -g -O2 -c -o lib/getprogname.o lib/getprogname.c
       > lib/getprogname.c: In function 'getprogname':
       > lib/getprogname.c:287:4: error: #error "getprogname module not ported to this OS"
       >   287 | #  error "getprogname module not ported to this OS"
       >       |    ^~~~~
       > make[2]: *** [Makefile:2275: lib/getprogname.o] Error 1
       > make[2]: Leaving directory '/build/hello-2.12'
       > make[1]: *** [Makefile:2496: all-recursive] Error 1
       > make[1]: Leaving directory '/build/hello-2.12'
       > make: *** [Makefile:1899: all] Error 2
```

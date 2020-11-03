From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implementation of cr16 cross-compile
Date: Tue, 03 Nov 2020 08:59:19 +0000
Message-ID: <102049.c720987895@nixpkgs.nixlore.dev>
In-Reply-To: <102049@nixpkgs.nixlore.dev>
References: <102049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102049#issuecomment-720987895
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it compiles GCC successfully, however I get a linking error.

main.c
```c
int main() {
  return 0;
}
```
Log
```
$ $CC -o hello hello.c
/nix/store/dfcdwnbsyfwqc7pl0i3f4vgcw5xrrxvg-cr16-elf-binutils-2.31.1/bin/cr16-elf-ld: warning: -z now ignored
/nix/store/dfcdwnbsyfwqc7pl0i3f4vgcw5xrrxvg-cr16-elf-binutils-2.31.1/bin/cr16-elf-ld: warning: -z relro ignored
/nix/store/dfcdwnbsyfwqc7pl0i3f4vgcw5xrrxvg-cr16-elf-binutils-2.31.1/bin/cr16-elf-ld: /nix/store/hfcz93lhbsfpkpiygnj6b26ymkw62vbj-newlib-3.3.0-cr16-elf/cr16-elf/lib/crt1.o: in function `start':
(.text+0x1c): undefined reference to `_init'
/nix/store/dfcdwnbsyfwqc7pl0i3f4vgcw5xrrxvg-cr16-elf-binutils-2.31.1/bin/cr16-elf-ld: (.text+0x20): undefined reference to `_fini'
/nix/store/dfcdwnbsyfwqc7pl0i3f4vgcw5xrrxvg-cr16-elf-binutils-2.31.1/bin/cr16-elf-ld: /nix/store/hfcz93lhbsfpkpiygnj6b26ymkw62vbj-newlib-3.3.0-cr16-elf/cr16-elf/lib/libc.a(lib_a-fini.o): in function `_libc_fini_array':
/private/tmp/nix-build-newlib-3.3.0-cr16-elf.drv-0/newlib-3.3.0/cr16-elf/newlib/libc/misc/../../../.././newlib/libc/misc/fini.c:36: undefined reference to `_fini'
collect2: error: ld returned 1 exit status
```

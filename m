From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] Staging next
Date: Mon, 11 Jan 2021 18:51:26 +0000
Message-ID: <109007.c758150833@nixpkgs.nixlore.dev>
In-Reply-To: <109007@nixpkgs.nixlore.dev>
References: <109007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109007#issuecomment-758150833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

efivar fails to build. https://bugzilla.redhat.com/show_bug.cgi?id=1863475
Seems the previous fix is not sufficient now 
```
gcc -O2 -flto -g3 -I/build/source/src/include/   -specs=/build/source/gcc.specs  -L.   -Wl,-z,muldefs      -shared \
  -Wl,-soname,libefivar.so.1 \
  -Wl,--version-script=libefivar.map \
  -o libefivar.so dp.o dp-acpi.o dp-hw.o dp-media.o dp-message.o efivarfs.o error.o export.o guid.o guids.o guid-symbols.o lib.o vars.o -ldl 
/build/ccYvE2HT.s: Assembler messages:
/build/ccYvE2HT.s: Error: invalid attempt to declare external version name as default in symbol `efi_set_variable@@LIBEFIVAR_0.24'
lto-wrapper: fatal error: /nix/store/3fdszyx6f4gri2fsqpd6rm8ra44ih8qb-gcc-10.2.0/bin/gcc returned 1 exit status
compilation terminated.
/nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld: error: lto-wrapper failed
collect2: error: ld returned 1 exit status
make[1]: *** [/build/source/Make.rules:20: libefivar.so] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:14: all] Error 2
builder for '/nix/store/3nd9g148qhc0klbkbj0ivjck45gx6ijz-efivar-37.drv' failed with exit code 2
```
removing -flto unconditionally

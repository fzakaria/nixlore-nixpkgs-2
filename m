From: "rodarima" <rodarima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_DEBUG=1 causes libtool to fail to detect if -fPIC works
Date: Tue, 18 Jan 2022 12:07:56 +0000
Message-ID: <155467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155467
X-GitHub-Login: rodarima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting the attribute NIX_DEBUG=1 of any derivation that uses libtool to build a shared library, the checks performed by libtool against the compiler report that fpic is not supported.
```
...
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... no    <--- see here
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... no
checking if gcc supports -c -o file.o... (cached) no
checking if we can lock with hard links... yes
...
```
This is caused because libtool relies on the output of the compiler to be the same when compiling a simple test with and without `-fPIC`. As the `NIX_DEBUG=1` flag causes the compiler wrapper to print it's own arguments, the output changes and libtool interprets this change as an errror, as it could happened because the compiler emitted a warning of a not recognized flag (yes this is the actual test).

I [reported the problem to libtool](https://lists.gnu.org/archive/html/bug-libtool/2022-01/msg00000.html) a few days ago, but it doesn't seem to be easy to come up with a proper solution, so in the meantime I think it should be nice if we find a workaround.

To further complicate things, most packages are compiled with the "pic" hardening options by default, so even if that libtool check fails, the compiler wrapper will inject `-fPIC` internally when calling the actual compiler, so magically most packages are compiled without any issue.

I encountered this problem when building some custom derivations which have all hardening flags disabled, but the same behavior can be reproduced if you disable the PIC hardening with `hardeningDisable = [ "pic" ];` when building a library.

Here is a reproducer with xorg, which uses libtool and builds a shared library:
```
$ nix-build -E 'with import <nixpkgs> {}; xorg.xorgserver.overrideAttrs (old:{NIX_DEBUG=1; hardeningDisable=["pic"];})' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/tags/21.11.tar.gz
...
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/helper_exec.o: relocation R_X86_64_32 against `.rodata.str1.1' can not be used when making a shared object; recompile with -fPIC
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/helper_mem.o: relocation R_X86_64_32S against `.rodata' can not be used when making a shared object; recompile with -fPIC
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/xf86int10.o: relocation R_X86_64_32 against `.rodata.str1.1' can not be used when making a shared object; recompile with -fPIC
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/xf86x86emu.o: relocation R_X86_64_32S against hidden symbol `x_inb' can not be used when making a shared object
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/generic.o: relocation R_X86_64_32S against hidden symbol `genericMem' can not be used when making a shared object
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/x86emu.o: relocation R_X86_64_32S against `.rodata' can not be used when making a shared object; recompile with -fPIC
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: .libs/xf86x86emu.o: warning: relocation against `Int10Current' in read-only section `.text'
collect2: error: ld returned 1 exit status
make[4]: *** [Makefile:697: libint10.la] Error 1
make[4]: Leaving directory '/build/xorg-server-1.20.13/hw/xfree86/int10'
make[3]: *** [Makefile:870: all-recursive] Error 1
make[3]: Leaving directory '/build/xorg-server-1.20.13/hw/xfree86'
make[2]: *** [Makefile:679: all] Error 2
make[2]: Leaving directory '/build/xorg-server-1.20.13/hw/xfree86'
make[1]: *** [Makefile:616: all-recursive] Error 1
make[1]: Leaving directory '/build/xorg-server-1.20.13/hw'
make: *** [Makefile:819: all-recursive] Error 1
builder for '/nix/store/1bwgh7qdn82d8avgsn3n8icd7lxwr7sk-xorg-server-1.20.13.drv' failed with exit code 2
error: build of '/nix/store/1bwgh7qdn82d8avgsn3n8icd7lxwr7sk-xorg-server-1.20.13.drv' failed

```
I'm not sure what is the best way to fix this problem. Maybe we can prefix the output of NIX_DEBUG with a token which is ignored by libtool. Another option may be to tell libtool that fpic is supported by setting some variable so the test is skipped. Or patch the `config.lt` file in `postConfigure`.

Here is the offending test in libtool:

https://github.com/autotools-mirror/libtool/blob/f51eddf0dbd1a3dd3119eb215d8a0b5ca451def5/m4/libtool.m4#L4883

### Notify maintainers

Not sure who maintains the stdenv builder. Ping @Ericson2314 @edolstra @alyssais

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result. (I added the -I flag, otherwise it fails as I dont set it by default).
```console
$ nix-shell -p nix-info --run "nix-info -m" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/tags/21.11.tar.gz
 - system: `0`
 - host os: `Linux 4.4.49-92.14-default, SLES, 12-SP2`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `""`
 - channels(ram): `""`
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155467

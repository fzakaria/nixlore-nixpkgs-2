From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help wanted: implicit declaration of function
Date: Fri, 26 Jun 2020 13:28:09 +0000
Message-ID: <91609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91609
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am by no means a C/C++ programmer and am running into an issue with the testing kernels.

The build reports this:
```
  CC       /build/linux-5.8-rc2/build/tools/objtool/builtin-check.o
  CC       /build/linux-5.8-rc2/build/tools/objtool/builtin-orc.o
  CC       /build/linux-5.8-rc2/build/tools/objtool/elf.o
elf.c: In function 'read_symbols':
elf.c:378:8: error: implicit declaration of function 'gelf_getsymshndx'; did you mean 'gelf_getsym'? [-Werror=implicit-function-declaration]
  378 |   if (!gelf_getsymshndx(symtab->data, shndx_data, i, &sym->sym,
      |        ^~~~~~~~~~~~~~~~
      |        gelf_getsym
elf.c:378:8: error: nested extern declaration of 'gelf_getsymshndx' [-Werror=nested-externs]
cc1: all warnings being treated as errors
mv: cannot stat '/build/linux-5.8-rc2/build/tools/objtool/.elf.o.tmp': No such file or directory
make[4]: *** [/build/linux-5.8-rc2/tools/build/Makefile.build:97: /build/linux-5.8-rc2/build/tools/objtool/elf.o] Error 1
make[3]: *** [Makefile:64: /build/linux-5.8-rc2/build/tools/objtool/objtool-in.o] Error 2
make[2]: *** [Makefile:68: objtool] Error 2
make[1]: *** [/build/linux-5.8-rc2/Makefile:1858: tools/objtool] Error 2
make[1]: Leaving directory '/build/linux-5.8-rc2/build'
make: *** [Makefile:185: __sub-make] Error 2
builder for '/nix/store/qw3rplkabxd3l329p2a4fayfmsqc3f3a-linux-5.8-rc2.drv' failed with exit code 2
error: build of '/nix/store/qw3rplkabxd3l329p2a4fayfmsqc3f3a-linux-5.8-rc2.drv' failed
```

Here is the code it refers to:
https://github.com/torvalds/linux/blob/4e909124f8ed54b13e07e42273c3452b7deb5a0b/tools/objtool/elf.c#L378

I can't figure out which header is needed to get this function imported...
`elf.h` and `gelf.h` are already in scope. Searching the web has not been particularly successful :(
I don't think we would want to turn off `-Werror=implicit-function-declaration`, would we?

### Steps to reproduce
`nix-build -A linux_testing` on `master`

## Technical details

```
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-61-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(tsteinbach): `"nixpkgs-20.09pre228333.1ae28ebfdb7"`
 - nixpkgs: `/home/tsteinbach/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91609

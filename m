From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bpftools: add enableDebugger, set to false on Power64 (WIP)
Date: Fri, 23 Sep 2022 21:23:32 +0000
Message-ID: <192670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192670
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as draft for now; I will try to find and fix the root cause if possible.

###### Description of changes

`bpftools` is needed by `systemd`, but `bpf_dbg` is not.  Currently `bpf_dbg`
fails to build with the error message below.  Nothing else in the NixOS ISO
needs `bpf_dbg`, so until I can track down the root cause it's easier to simply
disable that build target.
```
error: builder for '/nix/store/daq740s0f31akfv12p828fv3ri01mv4p-bpftools-5.19.8.drv' failed with exit code 2;
       last 10 log lines:
       > gcc -Wall -O2 -D__EXPORTED_HEADERS__ -I/build/linux-5.19.8/tools/include/uapi -I/build/linux-5.19.8/tools/include -DDISASM_FOUR_ARGS_SIGNATURE -o bpf_asm bpf_asm.o bpf_exp.yacc.o bpf_exp.lex.o
       > gcc -Wall -O2 -D__EXPORTED_HEADERS__ -I/build/linux-5.19.8/tools/include/uapi -I/build/linux-5.19.8/tools/include -DDISASM_FOUR_ARGS_SIGNATURE -c -o bpf_dbg.o /build/linux-5.19.8/tools/bpf/bpf_dbg.c
       > In file included from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/asm/sigcontext.h:14,
       >                  from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/bits/sigcontext.h:30,
       >                  from /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/signal.h:301,
       >                  from /build/linux-5.19.8/tools/bpf/bpf_dbg.c:51:
       > /nix/store/kmpmsx894r939p7wbr6d3g3lfzm41i56-glibc-2.35-163-dev/include/asm/elf.h:160:9: error: unknown type name '__vector128'
       >   160 | typedef __vector128 elf_vrreg_t;
       >       |         ^~~~~~~~~~~
       > make: *** [Makefile:67: bpf_dbg.o] Error 1
       For full logs, run 'nix log /nix/store/daq740s0f31akfv12p828fv3ri01mv4p-bpftools-5.19.8.drv'.
```
###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192670
base-commit: 8cc58a4b1e4532d9a97a7db895092fcbeb812610

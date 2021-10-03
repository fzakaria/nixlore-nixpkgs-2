From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bpftrace: 0.13.0 failing to build
Date: Sun, 03 Oct 2021 09:40:12 +0000
Message-ID: <140358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140358
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3qrvr0wzrfr4cli0bzb1v7d1p2sb290p-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching file src/utils.cpp
Hunk #1 succeeded at 403 with fuzz 2 (offset 263 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/share/doc/bpftrace -DCMAKE_INSTALL_INFODIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xz568rf7cdf16ibjib4q7sayvrvv1c1y-bpftrace-0.13.0-man/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/6h5krn532h5zhjqqw0xxzamaicdysap0-bpftrace-0.13.0 -DBUILD_TESTING=FALSE -DLIBBCC_INCLUDE_DIRS=/nix/store/8airlycjx1w0aa8czjbgzg2jg2izyg50-bcc-0.20.0/include 
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/0sqbi0agffx7fvzgr4zvr3zk1l6kdnr4-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0sqbi0agffx7fvzgr4zvr3zk1l6kdnr4-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found LibBcc: /nix/store/8airlycjx1w0aa8czjbgzg2jg2izyg50-bcc-0.20.0/lib/libbcc.so  
-- Performing Test LIBBCC_ATTACH_KPROBE_SIX_ARGS_SIGNATURE
-- Performing Test LIBBCC_ATTACH_KPROBE_SIX_ARGS_SIGNATURE - Success
-- Performing Test LIBBCC_ATTACH_UPROBE_SEVEN_ARGS_SIGNATURE
-- Performing Test LIBBCC_ATTACH_UPROBE_SEVEN_ARGS_SIGNATURE - Success
-- Found LibElf: /nix/store/5xy3lyc8xiw9bmg4sqmvgl24apfvy13z-elfutils-0.182/lib/libelf.so  
-- Performing Test ELF_GETSHDRSTRNDX
-- Performing Test ELF_GETSHDRSTRNDX - Success
-- Found BISON: /nix/store/j7qy9hfibxlhpymbvfpkw1pvj47nlq4i-bison-3.7.6/bin/bison (found version "3.7.6") 
-- Found FLEX: /nix/store/sb8w810aimf9szi9czc1w98bxkzgx18x-flex-2.6.4/bin/flex (found version "2.6.4") 
-- Looking for name_to_handle_at
-- Looking for name_to_handle_at - found
-- Found LibBpf: /nix/store/0wr39gja6idsnf20v6zn6rj909d7xi1k-libbpf-0.4.0/lib/libbpf.so  
-- Looking for btf_dump__new
-- Looking for btf_dump__new - not found
-- Looking for btf_dump__emit_type_decl
-- Looking for btf_dump__emit_type_decl - not found
-- Looking for bpf_map_lookup_batch
-- Looking for bpf_map_lookup_batch - found
-- Looking for bpf_link_create
-- Looking for bpf_link_create - found
-- Found LibBfd: /nix/store/v92kh6gn5l3nmj7bg81jvdwf8y5c4j6f-libbfd-2.35.1/lib/libbfd.so  
-- Found LibOpcodes: /nix/store/g13qzhcp8s5d8x8rz529xwbzs7havchm-libopcodes-2.35.1/lib/libopcodes.so  
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE
-- Performing Test LIBBFD_DISASM_FOUR_ARGS_SIGNATURE - Success
-- Looking for bcc_prog_load
-- Looking for bcc_prog_load - found
-- Looking for bcc_create_map
-- Looking for bcc_create_map - found
-- Looking for bcc_elf_foreach_sym
-- Looking for bcc_elf_foreach_sym - found
-- Looking for bpf_attach_kfunc
-- Looking for bpf_attach_kfunc - found
-- Looking for bcc_usdt_addsem_probe
-- Looking for bcc_usdt_addsem_probe - found
-- Looking for bcc_prog_load_xattr
-- Looking for bcc_prog_load_xattr - found
-- Looking for sys/sdt.h
-- Looking for sys/sdt.h - not found
-- Found LLVM 7.1.0: ///nix/store/aqw0yywh7jdml9m7s143cmsf9dc2lpkm-llvm-7.1.0-dev/lib/cmake/llvm/
-- Configuring done
-- Generating done
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j6 -l6 SHELL=/nix/store/qfb4j7w2fjjq953nd9xncz5mymj5n0kb-bash-5.1-p8/bin/bash
[  2%] [34m[1m[FLEX][flex_lexer] Building scanner with flex 2.6.4[0m
[  2%] [34m[1m[BISON][bison_parser] Building parser with bison 3.7.6[0m
src/lexer.l:230: warning, -s option given but default rule can be matched
src/parser.yy:5.1-36: warning: deprecated directive: '%define parser_class_name { Parser }', use '%define api.parser.class { Parser }' [-Wdeprecated]
    5 | %define parser_class_name { Parser }
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      | %define api.parser.class { Parser }
src/parser.yy: warning: 4 shift/reduce conflicts [-Wconflicts-sr]
src/parser.yy: warning: 1 reduce/reduce conflict [-Wconflicts-rr]
src/parser.yy: note: rerun with option '-Wcounterexamples' to generate conflict counterexamples
[  3%] [32mBuilding CXX object src/arch/CMakeFiles/arch.dir/x86_64.cpp.o[0m
[  4%] [32mBuilding CXX object resources/CMakeFiles/resources.dir/headers.cpp.o[0m
[  6%] [34m[1mGenerating bashreadline.8.gz[0m
[  6%] [34m[1mGenerating biolatency.8.gz[0m
[  7%] [34m[1mGenerating biosnoop.8.gz[0m
[  8%] [34m[1mGenerating biostacks.8.gz[0m
[ 10%] [34m[1mGenerating bitesize.8.gz[0m
[ 11%] [34m[1mGenerating bpftrace.8.gz[0m
[ 12%] [34m[1mGenerating capable.8.gz[0m
[ 13%] [34m[1mGenerating cpuwalk.8.gz[0m
[ 14%] [34m[1mGenerating dcsnoop.8.gz[0m
[ 15%] [34m[1mGenerating execsnoop.8.gz[0m
[ 16%] [34m[1mGenerating gethostlatency.8.gz[0m
[ 17%] [34m[1mGenerating killsnoop.8.gz[0m
[ 20%] [34m[1mGenerating loads.8.gz[0m
[ 20%] [34m[1mGenerating mdflush.8.gz[0m
[ 21%] [34m[1mGenerating naptime.8.gz[0m
[ 22%] [32m[1mLinking CXX static library libresources.a[0m
[ 23%] [34m[1mGenerating oomkill.8.gz[0m
[ 24%] [34m[1mGenerating opensnoop.8.gz[0m
[ 25%] [34m[1mGenerating pidpersec.8.gz[0m
[ 27%] [34m[1mGenerating runqlat.8.gz[0m
[ 27%] [34m[1mGenerating runqlen.8.gz[0m
[ 28%] [34m[1mGenerating setuids.8.gz[0m
[ 30%] [34m[1mGenerating statsnoop.8.gz[0m
[ 31%] [34m[1mGenerating swapin.8.gz[0m
[ 32%] [34m[1mGenerating syncsnoop.8.gz[0m
[ 32%] Built target resources
[ 33%] [34m[1mGenerating syscount.8.gz[0m
[ 34%] [34m[1mGenerating tcpaccept.8.gz[0m
[ 35%] [34m[1mGenerating tcpconnect.8.gz[0m
[ 36%] [34m[1mGenerating tcpdrop.8.gz[0m
[ 37%] [34m[1mGenerating tcplife.8.gz[0m
[ 38%] [34m[1mGenerating tcpretrans.8.gz[0m
[ 40%] [34m[1mGenerating tcpsynbl.8.gz[0m
[ 41%] [34m[1mGenerating threadsnoop.8.gz[0m
[ 42%] [34m[1mGenerating vfscount.8.gz[0m
[ 43%] [34m[1mGenerating vfsstat.8.gz[0m
[ 44%] [34m[1mGenerating writeback.8.gz[0m
[ 45%] [34m[1mGenerating xfsdist.8.gz[0m
[ 45%] Built target man
src/parser.yy: warning: fix-its can be applied.  Rerun with option '--update'. [-Wother]
[ 46%] [32mBuilding CXX object CMakeFiles/parser.dir/parser.tab.cc.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/parser.dir/lex.yy.cc.o[0m
[ 48%] [32m[1mLinking CXX static library libarch.a[0m
[ 48%] Built target arch
[ 50%] [32m[1mLinking CXX static library libparser.a[0m
[ 50%] Built target parser
[ 51%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/ast.cpp.o[0m
[ 52%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/attachpoint_parser.cpp.o[0m
[ 53%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/codegen_llvm.cpp.o[0m
[ 55%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/field_analyser.cpp.o[0m
[ 56%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/fake_map.cpp.o[0m
[ 56%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/irbuilderbpf.cpp.o[0m
[ 57%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/pass_manager.cpp.o[0m
[ 58%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/portability_analyser.cpp.o[0m
[ 60%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/printer.cpp.o[0m
[ 61%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/resource_analyser.cpp.o[0m
[ 62%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/semantic_analyser.cpp.o[0m
[ 63%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/signal.cpp.o[0m
[ 64%] [32mBuilding CXX object src/ast/CMakeFiles/ast.dir/visitors.cpp.o[0m
[ 65%] [32m[1mLinking CXX static library libast.a[0m
[ 65%] Built target ast
[ 66%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/attached_probe.cpp.o[0m
[ 67%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/bpffeature.cpp.o[0m
[ 68%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/bpforc.cpp.o[0m
[ 71%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/bpftrace.cpp.o[0m
[ 71%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/btf.cpp.o[0m
[ 72%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/build_info.cpp.o[0m
[ 73%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/child.cpp.o[0m
[ 74%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/clang_parser.cpp.o[0m
[ 75%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/disasm.cpp.o[0m
[ 76%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/driver.cpp.o[0m
[ 77%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/imap.cpp.o[0m
[ 78%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/lockdown.cpp.o[0m
[ 80%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/log.cpp.o[0m
[ 81%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/map.cpp.o[0m
[ 82%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/mapkey.cpp.o[0m
[ 83%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/output.cpp.o[0m
[ 84%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/probe_matcher.cpp.o[0m
[ 85%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/procmon.cpp.o[0m
[ 86%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/printf.cpp.o[0m
[ 87%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/relocator.cpp.o[0m
[ 88%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/resolve_cgroupid.cpp.o[0m
[ 90%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/required_resources.cpp.o[0m
[ 91%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/struct.cpp.o[0m
[ 92%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/tracepoint_format_parser.cpp.o[0m
[ 93%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/types.cpp.o[0m
[ 94%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/usdt.cpp.o[0m
[ 95%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/utils.cpp.o[0m
[ 96%] [32mBuilding CXX object src/CMakeFiles/libbpftrace.dir/bfd-disasm.cpp.o[0m
[ 97%] [32m[1mLinking CXX static library libbpftrace.a[0m
[ 97%] Built target libbpftrace
[ 98%] [32mBuilding CXX object src/CMakeFiles/bpftrace.dir/main.cpp.o[0m
[100%] [32m[1mLinking CXX executable bpftrace[0m
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: libbpftrace.a(bpftrace.cpp.o): undefined reference to symbol 'bpf_iter_create@@LIBBPF_0.0.9'
/nix/store/fp2h123793bxln4cjxy0mz08sf4nx2m3-binutils-2.35.1/bin/ld: /nix/store/0wr39gja6idsnf20v6zn6rj909d7xi1k-libbpf-0.4.0/lib/libbpf.so.0: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/bpftrace.dir/build.make:108: src/bpftrace] Error 1
make[1]: *** [CMakeFiles/Makefile2:344: src/CMakeFiles/bpftrace.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

Maybe: #129079

### Steps To Reproduce
Steps to reproduce the behavior:

0. Switch `nixpkgs` to 82155ff501c7622cb2336646bb62f7624261f6d7

1. `nix-build -A linuxPackages.bpftrace`

### Expected behavior

It should build

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Debian Janitor also has a [build log](https://janitor.debian.net/cupboard/pkg/bpftrace/f11aac27-b42c-4908-8b34-9c1f0b45a640/).

### Notify maintainers


cc @rvl @thoughtpolice #129079

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.7, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(abbe): `""`
 - channels(root): `"nixpkgs-unstable-20.09pre242059.01ed700247e"`
 - nixpkgs: `/nix/store/1y8fdj2a951by77n3vfpi6jyhmj2fvyg-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ linuxPackages.bpftrace linuxPackages_zen.bpftrace ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140358

From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Wed, 22 Dec 2021 00:34:03 +0000
Message-ID: <150880.c999189195@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-999189195
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This branch](https://github.com/toonn/nixpkgs/tree/xnu-cmds-bump?rgh-link-date=2021-12-21T20%3A16%3A31Z) has an attempt to bump network_cmds to 10.13.6 if you really want to look into it.

I'm getting this, I assume you have the same?
```
xnu> awk: awk: cmd. line:cmd. line:383: 383: warning: warning: escape sequence `\*' treated as plain `*'escape sequence `\*' treated as plain `*'
xnu> awk: awk: cmd. line:cmd. line:476: 476: warning: warning: escape sequence `\(' treated as plain `('escape sequence `\(' treated as plain `('
xnu> awk: awk: cmd. line:cmd. line:476: 476: warning: warning: escape sequence `\)' treated as plain `)'escape sequence `\)' treated as plain `)'
xnu> make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
xnu> make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
xnu> make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
xnu> make[2]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
xnu> make[1]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.top:321: build_exporthdrs_mi_bootstrap_DEVELOPMENT^X86_64^NONE] Error 2
xnu> make[1]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16'
xnu> make: *** [Makefile:190: exporthdrs] Error 2
error: builder for '/nix/store/gl5y4p0mgdw0qh4dmcq02lf8260b6sgn-xnu-3789.70.16.drv' failed with exit code 2;
       last 10 log lines:
       >
       > awk: awk: cmd. line:cmd. line:476: 476: warning: warning: escape sequence `\)' treated as plain `)'escape sequence `\)' treated as plain `)'
       >
       > make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
       > make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
       > make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
       > make[2]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
       > make[1]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.top:321: build_exporthdrs_mi_bootstrap_DEVELOPMENT^X86_64^NONE] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16'
       > make: *** [Makefile:190: exporthdrs] Error 2
       For full logs, run 'nix log /nix/store/gl5y4p0mgdw0qh4dmcq02lf8260b6sgn-xnu-3789.70.16.drv'.
error: 1 dependencies of derivation '/nix/store/4r6713n3hb5wxsrpzs2hqbwhc10h59vk-xnu-4570.71.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4zb0f2f5zr4qxx20r7py8g6kdz5yj8cf-network_cmds-543.50.4.drv' failed to build
```
I'm out of my depth here :/

Full log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/58mgs7ibfmbfsn5qc1ljv2s7bvi8rncw-xnu-3789.70.16.tar.gz
source root is xnu-3789.70.16
setting SOURCE_DATE_EPOCH to timestamp 1503426506 of file xnu-3789.70.16/osfmk/x86_64/idt64.s
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/yhhwdxmfjs0xvqmyqnlibkhxpcbyp3h9-python3.patch
patching file bsd/kern/makekdebugevents.py
substituteStream(): WARNING: pattern '-Werror ' doesn't match anything in file 'makedefs/MakeInc.cmd'
substituteStream(): WARNING: pattern '/usr/local/include' doesn't match anything in file 'libsyscall/xcodescripts/mach_install_mig.sh'
substituteStream(): WARNING: pattern ' -o 0' doesn't match anything in file 'libsyscall/xcodescripts/mach_install_mig.sh'
patching script interpreter paths in .
./tools/symbolify.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/pww2ym3pvp85p5jrrr5hnm518f3nl0s3-python3-minimal-3.9.9/bin/python"
./tools/trace/ios_trace_ipc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/remote_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash"
./tools/xcrun_cache.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/MPMMTest/MPMMtest_run.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash"
./tools/tests/execperf/test.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/embd_bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/mk_tarball: interpreter directive changed from "#!/bin/sh -x" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -x"
./tools/tests/libMicro/bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/od_account_delete.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash"
./tools/tests/libMicro/od_account_create.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash"
./tools/tests/libMicro/wrapper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/benchDS.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/multiview.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/create_stuff.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/tests/libMicro/coreos_bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/lldbmacros/core/syntax_checker.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/pww2ym3pvp85p5jrrr5hnm518f3nl0s3-python3-minimal-3.9.9/bin/python"
./tools/lldbmacros/plugins/iosspeedtracer.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./tools/lldbmacros/kcdata.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/pww2ym3pvp85p5jrrr5hnm518f3nl0s3-python3-minimal-3.9.9/bin/python"
./tools/reindent.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./config/newvers.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/6fknwgb5fsrxz0kdnd6c91dc7yl2mv16-perl-5.34.0/bin/perl"
./config/list_supported.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash"
./config/generate_linker_exports.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./SETUP/newvers: interpreter directive changed from "#!/bin/sh -" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -"
./bsd/vfs/vnode_if.sh: interpreter directive changed from "#!/bin/sh -" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -"
./bsd/kern/makekdebugevents.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/pww2ym3pvp85p5jrrr5hnm518f3nl0s3-python3-minimal-3.9.9/bin/python"
./bsd/kern/makesyscalls.sh: interpreter directive changed from "#! /bin/sh -" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -"
./bsd/sys/make_posix_availability.sh: interpreter directive changed from "#! /bin/sh -" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -"
./bsd/sys/make_symbol_aliasing.sh: interpreter directive changed from "#! /bin/bash -" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash -"
./bsd/miscfs/devfs/reproto.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh"
./libsyscall/xcodescripts/create-syscalls.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/6fknwgb5fsrxz0kdnd6c91dc7yl2mv16-perl-5.34.0/bin/perl"
./libsyscall/xcodescripts/filter_mig.awk: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/llxphwq5gbafs4ayqmp63awm31c1gmiw-gawk-5.1.1/bin/awk -f"
./libsyscall/xcodescripts/compile-syscalls.pl: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/6fknwgb5fsrxz0kdnd6c91dc7yl2mv16-perl-5.34.0/bin/perl"
./libsyscall/xcodescripts/mach_install_mig.sh: interpreter directive changed from "#!/bin/sh -xe" to "/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/sh -xe"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j10 -l10 SHELL=/nix/store/fj8xzdjwj78f6ghlsf3ci5dzw6fbkfgn-bash-5.1-p12/bin/bash exporthdrs
make[1]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16'
make[2]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/kextsymboltool'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/replacecontents'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/setsegname'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/config'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/decomment'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/installfile'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/kextsymboltool'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/setsegname'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/replacecontents'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/config'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/decomment'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/installfile'
HOST_CC       kextsymboltool.o
HOST_CC       setsegname.o
HOST_BISON    parser.c
HOST_CC       externs.o
HOST_CC       replacecontents.o
HOST_CC       openp.o
HOST_CC       installfile.o
HOST_CC       decomment.o
HOST_CC       searchp.o
HOST_CC       main.o
HOST_CC       mkheaders.o
HOST_CC       mkioconf.o
HOST_LD       replacecontents
HOST_CC       mkmakefile.o
HOST_FLEX     lexer.yy.c
HOST_LD       installfile
HOST_LD       decomment
HOST_LD       setsegname
HOST_LD       kextsymboltool
HOST_CC       parser.o
HOST_CC       lexer.yy.o
HOST_CODESIGN replacecontents
HOST_CODESIGN installfile
HOST_LD       config
-s - replacecontents
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/replacecontents'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/replacecontents'
HOST_CODESIGN setsegname
HOST_CODESIGN decomment
-s - installfile
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/installfile'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/installfile'
-s - setsegname
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/setsegname'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/setsegname'
-s - decomment
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/decomment'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/decomment'
HOST_CODESIGN kextsymboltool
-s - kextsymboltool
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/kextsymboltool'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/kextsymboltool'
HOST_CODESIGN config
-s - config
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/config'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP/config'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/SETUP'
make[2]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj'
make[2]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
make[2]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libsa'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/config'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/config'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libsa'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/i386'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/bsm'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/i386'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/atm'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/bsm'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/machine'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/atm'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/machine'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/machine'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/machine'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/machine'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev/random'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/machine'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev/random'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/i386'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/i386'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/nvram'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/nvram'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/nvram'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/bsm'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev/random'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev/random'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/nvram'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/machine'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/bsm'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/machine'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/machine'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/machine'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/dev'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/libkern'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/platform'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/c++'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/atm'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/atm'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/power'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/libkern'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/c++'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/libkern'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/libkern'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/i386'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/machine'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/platform'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/machine'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/i386'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/power'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/i386'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libsa'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libsa'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/machine'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/machine'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach/i386'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/i386'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/i386'
MIG clock.h
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/i386'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/security'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/power'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/power'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/i386'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/pwr_mgt'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/platform'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/platform'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/rtc'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/system_management'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/i386'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/c++'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/c++'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/machine'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/machine'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert/pexpert'
make[3]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/config'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/pexpert'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/crypto'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/crypto'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/config'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/net'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/fifofs'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/devfs'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/net'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/rtc'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/system_management'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/devfs'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/fifofs'
clang-11: [0;1;31merror: [0mcannot use 'cpp-output' output with multiple -arch options[0m
mig: fatal: "<no name yet>", line -1: no SubSystem declaration
make[5]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/osfmk/mach/Makefile:223: clock.h] Error 1
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[4]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.dir:74: build_exporthdrs_mi] Error 2
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/mach'
make[3]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.dir:74: build_exporthdrs_mi_recurse_into_mach] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk'
make[2]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.dir:74: build_exporthdrs_mi_recurse_into_osfmk] Error 2
make[2]: *** Waiting for unfinished jobs....
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/fifofs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/fifofs'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/routefs'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/devfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/devfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/routefs'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/crypto'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern/crypto'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/rtc'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/system_management'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/rtc'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/system_management'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/union'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/specfs'
[] GENERATING libkern/version.h from /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/libkern/libkern/version.h.template
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/specfs'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet6'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/union'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/os'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netkey'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet6'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/union'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/union'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/specfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/specfs'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/os'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netkey'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netkey'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/pwr_mgt'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netkey'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit/pwr_mgt'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/nullfs'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs/nullfs'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/miscfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/i386'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/i386'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/os'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/os'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/uuid'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security/audit'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/x86_64'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/firehose'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/x86_64'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/uuid'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security/audit'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys/_types'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet6'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet6'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/firehose'
make[6]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys/_types'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/uuid'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/x86_64'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/uuid'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/net'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk/x86_64'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/net'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/osfmk'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security/audit'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/netinet'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security/audit'
make[4]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vm'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vfs'
make[2]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/firehose'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/firehose'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vm'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/security'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vfs'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vfs'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vm'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/vm'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern/libkern'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/libkern'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit/IOKit'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/iokit'
make[6]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys/_types'
make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys/_types'
make[5]: Entering directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
[] GENERATING /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/syscall.codes from /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/bsd/kern/syscalls.master
awk: cmd. line:383: warning: escape sequence `\*' treated as plain `*'
awk: cmd. line:476: warning: escape sequence `\(' treated as plain `('
awk: cmd. line:476: warning: escape sequence `\)' treated as plain `)'
[] GENERATING bsd/sys/syscall.h from /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/bsd/kern/syscalls.master
[] GENERATING bsd/sys/sysproto.h from /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/bsd/kern/syscalls.master
[] GENERATING bsd/sys/kdebugevents.h from /private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/trace.codes
awk: awk: cmd. line:cmd. line:383: 383: warning: warning: escape sequence `\*' treated as plain `*'escape sequence `\*' treated as plain `*'

awk: awk: cmd. line:cmd. line:476: 476: warning: warning: escape sequence `\(' treated as plain `('escape sequence `\(' treated as plain `('

awk: awk: cmd. line:cmd. line:476: 476: warning: warning: escape sequence `\)' treated as plain `)'escape sequence `\)' treated as plain `)'

make[5]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
make[4]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd/sys'
make[3]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64/bsd'
make[2]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/BUILD/obj/DEVELOPMENT_X86_64'
make[1]: *** [/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16/makedefs/MakeInc.top:321: build_exporthdrs_mi_bootstrap_DEVELOPMENT^X86_64^NONE] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-xnu-3789.70.16.drv-0/xnu-3789.70.16'
make: *** [Makefile:190: exporthdrs] Error 2
```

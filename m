From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Fri, 26 Aug 2022 22:15:13 +0000
Message-ID: <185569.c1229005804@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1229005804
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I ran,
```console
~/C/nixpkgs on libstd-prefix-staging
❯ nix build -f . xcbuild
```
which ran for about 45 minutes then failed when trying to build `dejagnu`. I ran the same command again and had the same issue.

I then tried again with sandboxing enabled,
```console
~/C/nixpkgs on libstd-prefix-staging
❯ nix --option sandbox true build -f . xcbuild
```
and the build picked up where it left off, and finished after another couple of hours.

Here's the log of the failed build for `dejagnu` when sandboxing wasn't enabled (unfortunately it's not really that helpful):

Failed dejagnu build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/lhfgbqdaizrv41549mm458r900qqya8r-dejagnu-1.6.3.tar.gz
source root is dejagnu-1.6.3
setting SOURCE_DATE_EPOCH to timestamp 1623898533 of file dejagnu-1.6.3/doc/stamp-vti
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/aprcyq4m92gg3zzs1mz9da5xn901mak8-dejagnu-1.6.3
checking for a BSD-compatible install... /nix/store/z3d2skwvafb2rdfhbwivkp4lfhr21njp-coreutils-9.1/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/z3d2skwvafb2rdfhbwivkp4lfhr21njp-coreutils-9.1/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make sets $(MAKE)... (cached) yes
checking for gawk... (cached) gawk
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of clang... none
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... none
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: executing depfiles commands
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/zmfjjgbm4bjxwx46i4pdic51jg64lgjq-bash-5.1-p16/bin/bash
Done. Now run 'make install'.
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Done. Now run 'make install'.
make  unit
make[1]: Entering directory '/private/tmp/nix-build-dejagnu-1.6.3.drv-0/dejagnu-1.6.3/build'
clang++ -DPACKAGE_NAME=\"GNU\ DejaGnu\" -DPACKAGE_TARNAME=\"dejagnu\" -DPACKAGE_VERSION=\"1.6.3\" -DPACKAGE_STRING=\"GNU\ DejaGnu\ 1.6.3\" -DPACKAGE_BUGREPORT=\"bug-dejagnu@gnu.org\" -DPACKAGE_URL=\"http://www.gnu.org/software/dejagnu/\" -DPACKAGE=\"dejagnu\" -DVERSION=\"1.6.3\" -I. -I..    -I.. -g -g -O2 -c -o testsuite/libdejagnu/unit.o ../testsuite/libdejagnu/unit.cc
clang++ -I.. -g -g -O2   -o unit testsuite/libdejagnu/unit.o  
make[1]: Leaving directory '/private/tmp/nix-build-dejagnu-1.6.3.drv-0/dejagnu-1.6.3/build'
make  check-DEJAGNU
make[1]: Entering directory '/private/tmp/nix-build-dejagnu-1.6.3.drv-0/dejagnu-1.6.3/build'
Making a new site.exp file ...
srcdir='..'; export srcdir; \
EXPECT=expect; export EXPECT; \
if /nix/store/zmfjjgbm4bjxwx46i4pdic51jg64lgjq-bash-5.1-p16/bin/bash -c "../runtest --version" > /dev/null 2>&1; then \
  exit_status=0; l='launcher libdejagnu report-card runtest'; for tool in $l; do \
    if ../runtest  --tool $tool --srcdir $srcdir ; \
    then :; else exit_status=1; fi; \
  done; \
else echo "WARNING: could not find '../runtest'" 1>&2; :;\
fi; \
exit $exit_status
Using ../testsuite/lib/launcher.exp as tool init file.
Test run by nix-build-daemon on Fri Aug 26 22:08:16 2022
Native configuration is aarch64-apple-darwin22.1.0

		=== launcher tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/launcher.all/command.exp ...
Running ../testsuite/launcher.all/help.exp ...
Running ../testsuite/launcher.all/interp.exp ...
Running ../testsuite/launcher.all/verbose.exp ...

		=== launcher Summary ===

# of expected passes		54
Using ../testsuite/lib/libdejagnu.exp as tool init file.
Test run by nix-build-daemon on Fri Aug 26 22:08:19 2022
Native configuration is aarch64-apple-darwin22.1.0

		=== libdejagnu tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/libdejagnu/tunit.exp ...

		=== libdejagnu Summary ===

# of expected passes		5
Using ../testsuite/lib/report-card.exp as tool init file.
Test run by nix-build-daemon on Fri Aug 26 22:08:19 2022
Native configuration is aarch64-apple-darwin22.1.0

		=== report-card tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/report-card.all/onetest.exp ...
Running ../testsuite/report-card.all/passes.exp ...

		=== report-card Summary ===

# of expected passes		245
Using ../testsuite/lib/runtest.exp as tool init file.
Test run by nix-build-daemon on Fri Aug 26 22:08:20 2022
Native configuration is aarch64-apple-darwin22.1.0

		=== runtest tests ===

Schedule of variations:
    unix

Running target unix
Using ../baseboards/unix.exp as board description file for target.
Using ../config/unix.exp as generic interface file for target.
Using ../testsuite/../config/unix.exp as tool-and-target-specific interface file.
Running ../testsuite/runtest.libs/libs.exp ...
Running ../testsuite/runtest.libs/clone_output.test ...
Running ../testsuite/runtest.libs/config.test ...
Running ../testsuite/runtest.libs/remote.test ...
Running ../testsuite/runtest.libs/target.test ...
Running ../testsuite/runtest.libs/testcase_group.test ...
Running ../testsuite/runtest.libs/testsuite_can.test ...
Running ../testsuite/runtest.libs/testsuite_file.test ...
Running ../testsuite/runtest.libs/utils.test ...
Running ../testsuite/runtest.main/error.exp ...
Running ../testsuite/runtest.main/options.exp ...
Running ../testsuite/runtest.main/pr42399.exp ...
Running ../testsuite/runtest.main/pr48155.exp ...
Running ../testsuite/runtest.main/stats.exp ...

		=== runtest Summary ===

# of expected passes		298
# of unresolved testcases	2
DejaGnu version	1.6.3
Expect version	5.45.4
Tcl version	8.6

make[1]: *** [Makefile:1097: check-DEJAGNU] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dejagnu-1.6.3.drv-0/dejagnu-1.6.3/build'
make: *** [Makefile:1307: check-am] Error 2
```

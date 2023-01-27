From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Fri, 27 Jan 2023 21:30:19 +0000
Message-ID: <209536.c1407093500@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407093500
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lldb is broken on x86_64-darwin:
```
$ nix log /nix/store/bz13zzf212apfkiahkz9h2klg6rqxz3c-lldb-15.0.7.drv
<............>
[ 10%] Built target lldbUtility
[ 10%] Building CXX object source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/Host.mm.o
[ 10%] Building CXX object source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/HostInfoMacOSX.mm.o
[ 10%] Building CXX object source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/HostThreadMacOSX.mm.o
[ 10%] Building CXX object source/Plugins/Platform/QemuUser/CMakeFiles/lldbPluginPlatformQemuUser.dir/PlatformQemuUser.cpp.o
/tmp/nix-build-lldb-15.0.7.drv-0/lldb-src-15.0.7/lldb/source/Host/macosx/objcxx/Host.mm:36:10: fatal error: 'bsm/audit_session.h' file not found
#include <bsm/audit_session.h>
         ^~~~~~~~~~~~~~~~~~~~~
[ 10%] Linking CXX executable ../../bin/lldb-instr
[ 10%] Built target lldb-instr
1 error generated.
make[2]: *** [source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/build.make:76: source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/Host.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/tmp/nix-build-lldb-15.0.7.drv-0/lldb-src-15.0.7/lldb/source/Host/macosx/objcxx/HostInfoMacOSX.mm:236:52: error: use of undeclared identifier 'CPU_SUBTYPE_ARM64E'
    if (cputype == CPU_TYPE_ARM64 && cpusubtype == CPU_SUBTYPE_ARM64E) {
                                                   ^
1 error generated.
make[2]: *** [source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/build.make:90: source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/HostInfoMacOSX.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3617: source/Host/macosx/objcxx/CMakeFiles/lldbHostMacOSXObjCXX.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 10%] Linking CXX static library ../../../../lib/liblldbPluginPlatformQemuUser.a
[ 10%] Built target lldbPluginPlatformQemuUser
make: *** [Makefile:136: all] Error 2
```

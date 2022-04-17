From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libcap` fails to cross-compile from `gnu64` to `aarch64-multiplatform` on unstable
Date: Sun, 17 Apr 2022 05:23:45 +0000
Message-ID: <169010.c1100807038@nixpkgs.nixlore.dev>
In-Reply-To: <169010@nixpkgs.nixlore.dev>
References: <169010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169010#issuecomment-1100807038
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log:

```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/aiy19m5vjgwn7djzqy5mq8700cp41wy9-libcap-2.63.tar.xz
source root is libcap-2.63
setting SOURCE_DATE_EPOCH to timestamp 1642985125 of file libcap-2.63/libcap/include/uapi/linux/capability.h
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in ./progs/mkcapshdoc.sh
./progs/mkcapshdoc.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/30j23057fqnnc1p4jqmq73p0gxgn0frq-bash-5.1-p16/bin/bash"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/30j23057fqnnc1p4jqmq73p0gxgn0frq-bash-5.1-p16/bin/bash lib=lib PAM_CAP=yes BUILD_CC=\$\(CC_FOR_BUILD\) CC:=\$\(CC\)
make -C libcap all
make[1]: Entering directory '/build/libcap-2.63/libcap'
sed -e 's,@prefix@,/nix/store/271s2bbkc9n2wfp3nzb7mhd30arxbdpa-libcap-aarch64-unknown-linux-gnu-2.63-lib,' \
	-e 's,@exec_prefix@,/nix/store/9lsndn814c9yd71blccrdj9yfamc5fdd-libcap-aarch64-unknown-linux-gnu-2.63,' \
	-e 's,@libdir@,/nix/store/271s2bbkc9n2wfp3nzb7mhd30arxbdpa-libcap-aarch64-unknown-linux-gnu-2.63-lib/lib,' \
	-e 's,@includedir@,/nix/store/j9qs96r6ciyfcrp397hlk2j7x5773dww-libcap-aarch64-unknown-linux-gnu-2.63-dev/include,' \
	-e 's,@VERSION@,2.63,' \
	-e 's,@deps@,,' \
	libcap.pc.in >libcap.pc
make libpsx.pc
make[2]: Entering directory '/build/libcap-2.63/libcap'
sed -e 's,@prefix@,/nix/store/271s2bbkc9n2wfp3nzb7mhd30arxbdpa-libcap-aarch64-unknown-linux-gnu-2.63-lib,' \
	-e 's,@exec_prefix@,/nix/store/9lsndn814c9yd71blccrdj9yfamc5fdd-libcap-aarch64-unknown-linux-gnu-2.63,' \
	-e 's,@libdir@,/nix/store/271s2bbkc9n2wfp3nzb7mhd30arxbdpa-libcap-aarch64-unknown-linux-gnu-2.63-lib/lib,' \
	-e 's,@includedir@,/nix/store/j9qs96r6ciyfcrp397hlk2j7x5773dww-libcap-aarch64-unknown-linux-gnu-2.63-dev/include,' \
	-e 's,@VERSION@,2.63,' \
	-e 's,@deps@,,' \
	libpsx.pc.in >libpsx.pc
make[2]: Leaving directory '/build/libcap-2.63/libcap'
=> making cap_names.list.h from /build/libcap-2.63/libcap/../libcap/include/uapi/linux/capability.h
grep -E '^#define\s+CAP_([^\s]+)\s+[0-9]+\s*$' include/uapi/linux/capability.h | sed -e 's/^#define\s\+/{"/' -e 's/\s*$/},/' -e 's/\s\+/",/' -e 'y/ABCDEFGHIJKLMNOPQRSTUVWXYZ/abcdefghijklmnopqrstuvwxyz/' > cap_names.list.h
gcc -O2 -Dlinux -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code  -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include _makenames.c -o _makenames
./_makenames > cap_names.h
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include -c cap_alloc.c -o cap_alloc.o
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include -c cap_proc.c -o cap_proc.o
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include -c cap_extint.c -o cap_extint.o
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include -c cap_flag.c -o cap_flag.o
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include  -c cap_text.c -o cap_text.o
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include -c cap_file.c -o cap_file.o
ar rcs libcap.a cap_alloc.o cap_proc.o cap_extint.o cap_flag.o cap_text.o cap_file.o
ranlib libcap.a
make libcap.so
make[2]: Entering directory '/build/libcap-2.63/libcap'
aarch64-unknown-linux-gnu-gcc -O2  -Wall -Wwrite-strings -Wpointer-arith -Wcast-qual -Wcast-align -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wshadow -Wunreachable-code -fPIC -Dlinux -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -I/build/libcap-2.63/libcap/../libcap/include/uapi -I/build/libcap-2.63/libcap/../libcap/include   empty.c   -o empty
objcopy --dump-section .interp=loader.txt empty /dev/null
objcopy: Unable to recognise the format of the input file `empty'
make[2]: *** [Makefile:112: loader.txt] Error 1
make[2]: Leaving directory '/build/libcap-2.63/libcap'
make[1]: *** [Makefile:41: all] Error 2
make[1]: Leaving directory '/build/libcap-2.63/libcap'
make: *** [Makefile:12: all] Error 2
```

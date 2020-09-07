From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clinfo segfaults with AMD ROCm OpenCL stuff installed
Date: Mon, 07 Sep 2020 12:45:07 +0000
Message-ID: <97311.c688301651@nixpkgs.nixlore.dev>
In-Reply-To: <97311@nixpkgs.nixlore.dev>
References: <97311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97311#issuecomment-688301651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldd (which clinfo)`
```
	linux-vdso.so.1 (0x00007ffdc54ae000)
	libOpenCL.so.1 => /nix/store/bivzm2g7n0z43m0gi0vyi42fwhbkk0sr-ocl-icd-2.2.10/lib/libOpenCL.so.1 (0x00007f4909347000)
	libdl.so.2 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2 (0x00007f4909342000)
	libc.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6 (0x00007f4909183000)
	/nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f490936a000)
```
`ldd (cat /run/opengl-driver/etc/OpenCL/vendors/amdocl64.icd)`
```
	linux-vdso.so.1 (0x00007ffe8616d000)
	libdl.so.2 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libdl.so.2 (0x00007fb7ccaed000)
	libnuma.so.1 => /nix/store/j51hr03klkq4g2d9pm3qjpvd6v3xv474-numactl-2.0.13/lib/libnuma.so.1 (0x00007fb7ccade000)
	libamd_comgr.so.1 => /nix/store/4b8wzp5pg2w5cj0clq9xwmb44sng1nfk-rocm-comgr-3.7.0/lib/libamd_comgr.so.1 (0x00007fb7c92af000)
	libhsa-runtime64.so.1 => /nix/store/pcsrkw8k1207yra22v040sfrvpw8i11l-rocm-runtime-3.7.0/lib/libhsa-runtime64.so.1 (0x00007fb7c90ac000)
	librt.so.1 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/librt.so.1 (0x00007fb7c90a2000)
	libstdc++.so.6 => /nix/store/92ypl8ig7n2kwnm7s9anna1l3rs023gz-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007fb7c8ebf000)
	libm.so.6 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libm.so.6 (0x00007fb7c8d7e000)
	libgcc_s.so.1 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libgcc_s.so.1 (0x00007fb7c8d64000)
	libpthread.so.0 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libpthread.so.0 (0x00007fb7c8d43000)
	libc.so.6 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libc.so.6 (0x00007fb7c8b84000)
	/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007fb7ccc27000)
	libLLVM-11git.so => /nix/store/0fdlazsmnl47m199x7zd76xbmm386kf7-rocm-llvm-3.7.0-lib/lib/libLLVM-11git.so (0x00007fb7c4ec5000)
	libhsakmt.so.1 => /nix/store/8vnhjxysqaav90c0p0j8g6zikial7c0a-rocm-thunk-3.7.0/lib/libhsakmt.so.1 (0x00007fb7c4e9a000)
	libelf.so.1 => /nix/store/fgvq7kmlggk2xzb2xm0xwz9hvp5may8v-elfutils-0.180/lib/libelf.so.1 (0x00007fb7c4e7f000)
	libffi.so.7 => /nix/store/6c8sdzvzq0145pjdx7h10y1414x9hljj-libffi-3.3/lib/libffi.so.7 (0x00007fb7c4e70000)
	libz.so.1 => /nix/store/synxrw09w934ld6mnx0d9cndf51ak99b-zlib-1.2.11/lib/libz.so.1 (0x00007fb7c4e53000)
	libncursesw.so.6 => /nix/store/zcg8cyz14p8q1d51w6f8ybc4fvl28f6i-ncurses-6.2/lib/libncursesw.so.6 (0x00007fb7c4ddf000)
	libxml2.so.2 => /nix/store/c9jjr3lppnv24biyzzij06kf61j08aq4-libxml2-2.9.10/lib/libxml2.so.2 (0x00007fb7c4c77000)
```
`gdb clinfo`
```
GNU gdb (GDB) 9.2
Copyright (C) 2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from clinfo...
(No debugging symbols found in clinfo)
(gdb) run
Starting program: /nix/store/m577bl384qln7i3dvb1n1lk1sf6fxykn-user-environment/bin/clinfo
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libthread_db.so.1".

Program received signal SIGSEGV, Segmentation fault.
0x00007ffff7fe3018 in call_init.part ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2
(gdb) bt
#0  0x00007ffff7fe3018 in call_init.part ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2
#1  0x00007ffff7fe3186 in _dl_init ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2
#2  0x00007ffff7fe6f23 in dl_open_worker ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2
#3  0x00007ffff7f17e2c in _dl_catch_exception ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6
#4  0x00007ffff7fe67fa in _dl_open ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/ld-linux-x86-64.so.2
#5  0x00007ffff7fa9246 in dlopen_doit ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2
#6  0x00007ffff7f17e2c in _dl_catch_exception ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6
#7  0x00007ffff7f17e9f in _dl_catch_error ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6
#8  0x00007ffff7fa98f5 in _dlerror_run ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2
#9  0x00007ffff7fa92c6 in dlopen@@GLIBC_2.2.5 ()
   from /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libdl.so.2
#10 0x00007ffff7fb2aee in _open_driver ()
   from /nix/store/bivzm2g7n0z43m0gi0vyi42fwhbkk0sr-ocl-icd-2.2.10/lib/libOpenCL.so.1
#11 0x00007ffff7fb2fc7 in _initClIcd_real ()
   from /nix/store/bivzm2g7n0z43m0gi0vyi42fwhbkk0sr-ocl-icd-2.2.10/lib/libOpenCL.so.1
#12 0x00007ffff7fb4a44 in clGetPlatformIDs ()
   from /nix/store/bivzm2g7n0z43m0gi0vyi42fwhbkk0sr-ocl-icd-2.2.10/lib/libOpenCL.so.1
#13 0x00000000004023db in main ()
(gdb)
```
I used unstable clinfo and gdb.
I tried testing with all unstable packages for my whole system but it doesn't build because of man pages or something (I could never base my NixOS config on unstable, there's always a build error).

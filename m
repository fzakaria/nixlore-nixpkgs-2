From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Sat, 30 Apr 2022 09:41:13 +0000
Message-ID: <170856.c1113958629@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113958629
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue on my XPS 9575, which has an intel/AMD combination of GPUs.

@vcunat @dasj19 Would it be wise to revert https://github.com/NixOS/nixpkgs/pull/153994 until the problem is solved? It leaves NixOS in an unbootable state for multiple people.

Stack trace as follows:
```
Backtrace:
0: /nix/store/bnic4bpn6x1jy2j3glnzdw54km94p9xa-xorg-server-21.1.3/bin/X (OsSigHandler+0x25) [0x5b4065]
1: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6 (__sigaction+0x40) [0x7fca0a51a100]
2: /nix/store/bnic4bpn6x1jy2j3glnzdw54km94p9xa-xorg-server-21.1.3/bin/X (InitOutput+0x4e4) [0x487744]
3: /nix/store/bnic4bpn6x1jy2j3glnzdw54km94p9xa-xorg-server-21.1.3/bin/X (dix_main+0x194) [0x448694]
4: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6 (__libc_start_call_main+0x67) [0x7fca0a5061d7]
5: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6 (__libc_start_main+0x87) [0x7fca0a506297]
6: /nix/store/bnic4bpn6x1jy2j3glnzdw54km94p9xa-xorg-server-21.1.3/bin/X (_start+0x21) [0x431cd1]
Segmentation fault at address 0x10
```
My journal also prints a somewhat longer stack trace:

Longer stack trace
```
Process 3188 (X) of user 0 dumped core.

Module linux-vdso.so.1 with build-id 909cb9042689ea89219cfa7d31a71560fcd60053
Module libxcb-sync.so.1 without build-id.
Module libxcb-present.so.0 without build-id.
Module libxcb-dri3.so.0 without build-id.
Module libwayland-client.so.0 with build-id 478dc0a450a994b4ff1c898804d66cbc455332f8
Module libxcb-xfixes.so.0 without build-id.
Module libxcb-dri2.so.0 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libEGL_mesa.so.0 without build-id.
Module libEGL.so.1 without build-id.
Module libepoxy.so.0 without build-id.
Module libglamoregl.so without build-id.
Module libxml2.so.2 without build-id.
Module libncursesw.so.6 without build-id.
Module librt.so.1 with build-id 343641518055bf6b8d03121334efbb6217989ce3
Module libdrm_nouveau.so.2 without build-id.
Module libelf.so.0 without build-id.
Module libdrm_radeon.so.1 without build-id.
Module libLLVM-13.so with build-id 86bccfc1e8aa36cd871efe5eb685ff667d90bd69
Module libglapi.so.0 without build-id.
Module radeonsi_dri.so with build-id 97f01aa855cc512c598d8e52a099669f565a0b13
Module libdrm_intel.so.1 without build-id.
Module intel_drv.so without build-id.
Module libffi.so.8 without build-id.
Module libstdc++.so.6 without build-id.
Module libexpat.so.1 without build-id.
Module libwayland-server.so.0 with build-id c7a888822475eab697763e68e247d0a408b1a4ea
Module libgbm.so.1 without build-id.
Module libdrm_amdgpu.so.1 without build-id.
Module amdgpu_drv.so without build-id.
Module libxcb.so.1 without build-id.
Module libGLdispatch.so.0 without build-id.
Module libXext.so.6 without build-id.
Module libX11.so.6 without build-id.
Module libGLX.so.0 without build-id.
Module libGL.so.1 without build-id.
Module libglx.so without build-id.
Module libgpg-error.so.0 without build-id.
Module libgcrypt.so.20 without build-id.
Module libcap.so.2 without build-id.
Module liblz4.so.1 without build-id.
Module libzstd.so.1 without build-id.
Module libz.so.1 without build-id.
Module libpng16.so.16 without build-id.
Module libbz2.so.1 without build-id.
Module libfreetype.so.6 without build-id.
Module libfontenc.so.1 without build-id.
Module liblzma.so.5 without build-id.
Module libgcc_s.so.1 without build-id.
Module libdl.so.2 with build-id 996db863a8a94ece0b3b647fb439cbef036b87a5
Module ld-linux-x86-64.so.2 with build-id 33129cc93ec0791b7205f8d6bfee7b9b401c7575
Module libc.so.6 with build-id dbf06af5b7eff3f5f00bbc3059f0a1846d4d18c9
Module libpthread.so.0 with build-id 78ce1acfc3ecc151e20784512f5e6159ef123295
Module libm.so.6 with build-id b8bb4e6ba491f8635d3f954347368814bf883a9d
Module libXdmcp.so.6 without build-id.
Module libxshmfence.so.1 without build-id.
Module libsystemd.so.0 without build-id.
Module libXau.so.6 without build-id.
Module libXfont2.so.2 without build-id.
Module libpixman-1.so.0 with build-id 5ead88aefb081647c77e14c82ca969a78047767c
Module libdrm.so.2 without build-id.
Module libpciaccess.so.0 without build-id.
Module libxcvt.so.0 without build-id.
Module libunwind.so.8 without build-id.
Module libcrypto.so.1.1 with build-id 453490d4d70b4b73891ea09f077a41ea26fe7866
Module libudev.so.1 without build-id.
Module libdbus-1.so.3 without build-id.
Module Xorg without build-id.
Stack trace of thread 3188:
#0  0x00007fca0a564adf __pthread_kill_implementation (libc.so.6 + 0x8badf)
#1  0x00007fca0a51a062 raise (libc.so.6 + 0x41062)
#2  0x00007fca0a50545c abort (libc.so.6 + 0x2c45c)
#3  0x00000000005b6d4a OsAbort (Xorg + 0x1b6d4a)
#4  0x00000000005bc463 AbortServer (Xorg + 0x1bc463)
#5  0x00000000005bd3f6 FatalError (Xorg + 0x1bd3f6)
#6  0x00000000005b40c9 OsSigHandler (Xorg + 0x1b40c9)
#7  0x00007fca0a51a100 __restore_rt (libc.so.6 + 0x41100)
#8  0x0000000000487744 InitOutput (Xorg + 0x87744)
#9  0x0000000000448694 dix_main (Xorg + 0x48694)
#10 0x00007fca0a5061d7 __libc_start_call_main (libc.so.6 + 0x2d1d7)
#11 0x00007fca0a506297 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2d297)
#12 0x0000000000431cd1 _start (Xorg + 0x31cd1)

Stack trace of thread 3230:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3227:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3229:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3233:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3236:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3235:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3239:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3224:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca0995e550 __run__ (intel_drv.so + 0xb1550)
#3  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#4  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3226:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca0995e550 __run__ (intel_drv.so + 0xb1550)
#3  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#4  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3238:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3231:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3228:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3234:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3232:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3225:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca0995e550 __run__ (intel_drv.so + 0xb1550)
#3  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#4  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)

Stack trace of thread 3237:
#0  0x00007fca0a55fc05 __futex_abstimed_wait_common (libc.so.6 + 0x86c05)
#1  0x00007fca0a5623b2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x893b2)
#2  0x00007fca067e881b util_queue_thread_func (radeonsi_dri.so + 0xbb81b)
#3  0x00007fca067e8467 impl_thrd_routine (radeonsi_dri.so + 0xbb467)
#4  0x00007fca0a562eb2 start_thread (libc.so.6 + 0x89eb2)
#5  0x00007fca0a5e531c __clone3 (libc.so.6 + 0x10c31c)
ELF object binary architecture: AMD x86-64
```
Some X related config settings in my configuration:
```nix
{
services.xserver = {
        enable = true;
        xkbOptions = "eurosign:e";
        videoDrivers = [ "amdgpu" "intel" "vesa" ];
        wacom.enable = true;
};
hardware = {
      opengl = {
        driSupport32Bit = true;
        extraPackages32 = [pkgs.pkgsi686Linux.libva];
      };
};
}
```

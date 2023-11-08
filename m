From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Wed, 08 Nov 2023 06:27:11 +0000
Message-ID: <241692.c1801171586@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1801171586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin `stdenvBootstrapTools` are not regenerating on Hydra; @reckenrode do you have any insights?

https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents

https://hydra.nixos.org/build/239434541

Logfile: https://hydra.nixos.org/log/6dk492xqalbr20m5r6y54h36x27jmm0v-test.drv

```
ar cr lib/libhello.a lib/basename-lgpl.o lib/c-ctype.o lib/c-strcasecmp.o lib/c-strncasecmp.o lib/cloexec.o lib/close-stream.o lib/closeout.o lib/dirname.o lib/basename.o lib/dirname-lgpl.o lib/stripslash.o lib/exitfail.o lib/fd-hook.o lib/getprogname.o lib/hard-locale.o lib/localcharset.o lib/malloca.o lib/mbchar.o lib/mbiter.o lib/mbslen.o lib/mbsstr.o lib/mbuiter.o lib/progname.o lib/propername.o lib/quotearg.o lib/setlocale_null.o lib/stat-time.o lib/striconv.o lib/strnlen1.o lib/trim.o lib/unistd.o lib/unistr/u8-mbtoucr.o lib/unistr/u8-uctomb.o lib/unistr/u8-uctomb-aux.o lib/uniwidth/width.o lib/version-etc.o lib/version-etc-fsf.o lib/wctype-h.o lib/xmalloc.o lib/xalloc-die.o lib/xstriconv.o lib/xstrndup.o lib/error.o lib/fpending.o lib/getopt.o lib/getopt1.o lib/open.o lib/setlocale-lock.o lib/stat.o lib/strerror.o lib/strerror-override.o lib/wcwidth.o
dyld[74464]: missing symbol called
PLEASE submit a bug report to https://bugs.llvm.org/ and include the crash backtrace.
Stack dump:
0.      Program arguments: ar cr lib/libhello.a lib/basename-lgpl.o lib/c-ctype.o lib/c-strcasecmp.o lib/c-strncasecmp.o lib/cloexec.o lib/close-stream.o lib/closeout.o lib/dirname.o lib/basename.o lib/dirname-lgpl.o lib/stripslash.o lib/exitfail.o lib/fd-hook.o lib/getprogname.o lib/hard-locale.o lib/localcharset.o lib/malloca.o lib/mbchar.o lib/mbiter.o lib/mbslen.o lib/mbsstr.o lib/mbuiter.o lib/progname.o lib/propername.o lib/quotearg.o lib/setlocale_null.o lib/stat-time.o lib/striconv.o lib/strnlen1.o lib/trim.o lib/unistd.o lib/unistr/u8-mbtoucr.o lib/unistr/u8-uctomb.o lib/unistr/u8-uctomb-aux.o lib/uniwidth/width.o lib/version-etc.o lib/version-etc-fsf.o lib/wctype-h.o lib/xmalloc.o lib/xalloc-die.o lib/xstriconv.o lib/xstrndup.o lib/error.o lib/fpending.o lib/getopt.o lib/getopt1.o lib/open.o lib/setlocale-lock.o lib/stat.o lib/strerror.o lib/strerror-override.o lib/wcwidth.o 
0  libLLVM.dylib            0x00000001097b3264 llvm::sys::PrintStackTrace(llvm::raw_ostream&) + 68
1  libLLVM.dylib            0x00000001097b2220 llvm::sys::RunSignalHandlers() + 112
2  libLLVM.dylib            0x00000001097b3aec SignalHandler(int) + 388
3  libsystem_platform.dylib 0x000000018dc1ea24 _sigtramp + 56
4  dyld                     0x000000018d910d7c abort_with_payload_wrapper_internal + 104
5  dyld                     0x000000018d910db0 dyldVersionString + 0
6  dyld                     0x000000018d89c8a8 dyld4::CacheFinder::~CacheFinder() + 0
7  dyld                     0x000000018d8d2770 dyld4::APIs::_tlv_atexit(void (*)(void*), void*) + 0
8  ar                       0x0000000104acb3bc
9  ar                       0x0000000104ac904c
10 dyld                     0x000000018d897f28 start + 2236
make[2]: *** [Makefile:2161: lib/libhello.a] Killed: 9
make[2]: Leaving directory '/private/tmp/nix-build-test.drv-0/hello-2.12.1'
make[1]: *** [Makefile:2496: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-test.drv-0/hello-2.12.1'
make: *** [Makefile:1899: all] Error 2
```

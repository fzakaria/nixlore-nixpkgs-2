From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: XWayland Broken
Date: Tue, 31 May 2022 13:30:52 +0000
Message-ID: <171320.c1142140216@nixpkgs.nixlore.dev>
In-Reply-To: <171320@nixpkgs.nixlore.dev>
References: <171320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171320#issuecomment-1142140216
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found time to dig around for more evidence. Below is output of `journalctl --user -f` at the time of XWayland crash.

What else should I do to provide more useful evidence?

```
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE)
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) Backtrace:
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 0: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x15ec3b) [0x55ec3b]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 1: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x162665) [0x562665]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 2: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (0x7f966d423000+0x3d0e0) [0x7f966d4600e0]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 3: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x225f9) [0x4225f9]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 4: /nix/store/7m5ik9rhh55m021kzmg4hb4zjfj3lyyc-libffi-3.4.2/lib/libffi.so.8 (0x7f966d2d2000+0x780a) [0x7f966d2d980a]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 5: /nix/store/7m5ik9rhh55m021kzmg4hb4zjfj3lyyc-libffi-3.4.2/lib/libffi.so.8 (0x7f966d2d2000+0x6943) [0x7f966d2d8943]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 6: /nix/store/m1r1vlkzs997xnn8yprkb20dlcvmdfdd-wayland-1.20.0/lib/libwayland-client.so.0 (0x7f966dc1c000+0xa641) [0x7f966dc26641]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 7: /nix/store/m1r1vlkzs997xnn8yprkb20dlcvmdfdd-wayland-1.20.0/lib/libwayland-client.so.0 (0x7f966dc1c000+0x6a0a) [0x7f966dc22a0a]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 8: /nix/store/m1r1vlkzs997xnn8yprkb20dlcvmdfdd-wayland-1.20.0/lib/libwayland-client.so.0 (wl_display_dispatch_queue_pending+0x6c) [0x7f966dc2431c]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 9: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x22bdb) [0x422bdb]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 10: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x163051) [0x563051]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 11: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x15c8d3) [0x55c8d3]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 12: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x8fa2a) [0x48fa2a]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 13: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x93c94) [0x493c94]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 14: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (0x7f966d423000+0x29237) [0x7f966d44c237]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 15: /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/libc.so.6 (__libc_start_main+0x85) [0x7f966d44c2f5]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) 16: /nix/store/n9pypjdq6ql4z4lma54zji7jh8mq8z71-xwayland-22.1.1/bin/Xwayland (0x400000+0x1b521) [0x41b521]
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE)
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) Segmentation fault at address 0x30421
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE)
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: Fatal server error:
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE) Caught signal 11 (Segmentation fault). Server aborting
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1685]: (EE)
maj 31 15:24:58 obikawa-acer systemd-coredump[3655]: [🡕] Process 1685 (Xwayland) of user 1000 dumped core.
                                                     
                                                     Module linux-vdso.so.1 with build-id 95945c6f4f0a2d417f23f38a4d5cb85d7df2f0ad
                                                     Module libpciaccess.so.0 without build-id.
                                                     Module libdrm_intel.so.1 without build-id.
                                                     Module libdrm_nouveau.so.2 without build-id.
                                                     Module libdrm_amdgpu.so.1 without build-id.
                                                     Module libelf.so.0 without build-id.
                                                     Module libdrm_radeon.so.1 without build-id.
                                                     Module radeonsi_dri.so with build-id 10f2f466d66ed40371545133f7980225f0777fce
                                                     Module libxml2.so.2 without build-id.
                                                     Module libncursesw.so.6 without build-id.
                                                     Module librt.so.1 with build-id 81dcc5b293a378ea5ee6ff8ba1e67b8f55381439
                                                     Module libLLVM-13.so with build-id 80ccd16f892b1df7800128b1d0462bdadafd29de
                                                     Module libxcb-sync.so.1 without build-id.
                                                     Module libxcb-present.so.0 without build-id.
                                                     Module libxcb-dri3.so.0 without build-id.
                                                     Module libxcb-xfixes.so.0 without build-id.
                                                     Module libxcb-dri2.so.0 without build-id.
                                                     Module libX11-xcb.so.1 without build-id.
                                                     Module libglapi.so.0 without build-id.
                                                     Module libEGL_mesa.so.0 without build-id.
                                                     Module libEGL.so.1 without build-id.
                                                     Module libxcb.so.1 without build-id.
                                                     Module libresolv.so.2 with build-id a34d5b36b6ca2ae656d70f2d5ce85c4910e572c3
                                                     Module libkeyutils.so.1 without build-id.
                                                     Module libkrb5support.so.0 without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libGLdispatch.so.0 without build-id.
                                                     Module libXext.so.6 without build-id.
                                                     Module libX11.so.6 without build-id.
                                                     Module libGLX.so.0 without build-id.
                                                     Module libcom_err.so.3 without build-id.
                                                     Module libk5crypto.so.3 without build-id.
                                                     Module libkrb5.so.3 without build-id.
                                                     Module libgssapi_krb5.so.2 without build-id.
                                                     Module libdl.so.2 with build-id a4bfa88c56b19d9a13f5191cfe661e9b9f32140a
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libexpat.so.1 without build-id.
                                                     Module libwayland-server.so.0 with build-id b7c291429b07a569dbb762507d473d5fe96f3bfc
                                                     Module libffi.so.8 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libpng16.so.16 without build-id.
                                                     Module libbz2.so.1 without build-id.
                                                     Module libfreetype.so.6 without build-id.
                                                     Module libfontenc.so.1 without build-id.
                                                     Module ld-linux-x86-64.so.2 with build-id 2d4e3d041d24aa7a72377e8cc41e9336abd77ffb
                                                     Module libpthread.so.0 with build-id bff749b993405063a72406b65328ce34b1d20b2b
                                                     Module libc.so.6 with build-id c512f38583c48b03cc0011d4583d15cea2e94d03
                                                     Module libGL.so.1 without build-id.
                                                     Module libXau.so.6 without build-id.
                                                     Module libtirpc.so.3 without build-id.
                                                     Module libcrypto.so.1.1 with build-id 6823d8bff0118bd827d506ec1a5358388dbcac43
                                                     Module libxshmfence.so.1 without build-id.
                                                     Module libm.so.6 with build-id ab70ae196025b3056f0fc0ed85a43390cda0ea4a
                                                     Module libgbm.so.1 without build-id.
                                                     Module libepoxy.so.0 without build-id.
                                                     Module libdrm.so.2 without build-id.
                                                     Module libxcvt.so.0 without build-id.
                                                     Module libwayland-client.so.0 with build-id 1ad2241d03fac0e4d5ce29b88a6c907c522ea0fd
                                                     Module libXdmcp.so.6 without build-id.
                                                     Module libXfont2.so.2 without build-id.
                                                     Module libpixman-1.so.0 with build-id fcba032707c6a460d2ca5a81ffef4937ade58563
                                                     Module Xwayland without build-id.
                                                     Stack trace of thread 1685:
                                                     #0  0x00007f966d4aac1f __pthread_kill_implementation (libc.so.6 + 0x87c1f)
                                                     #1  0x00007f966d460042 raise (libc.so.6 + 0x3d042)
                                                     #2  0x00007f966d44b49c abort (libc.so.6 + 0x2849c)
                                                     #3  0x000000000056532a OsAbort (Xwayland + 0x16532a)
                                                     #4  0x0000000000569fa3 AbortServer (Xwayland + 0x169fa3)
                                                     #5  0x000000000056af36 FatalError (Xwayland + 0x16af36)
                                                     #6  0x00000000005626c9 OsSigHandler (Xwayland + 0x1626c9)
                                                     #7  0x00007f966d4600e0 __restore_rt (libc.so.6 + 0x3d0e0)
                                                     #8  0x00000000004225f9 xwl_screen_destroy_drm_lease_device (Xwayland + 0x225f9)
                                                     #9  0x00007f966d2d980a ffi_call_unix64 (libffi.so.8 + 0x780a)
                                                     #10 0x00007f966d2d8943 ffi_call_int (libffi.so.8 + 0x6943)
                                                     #11 0x00007f966dc26641 wl_closure_invoke (libwayland-client.so.0 + 0xa641)
                                                     #12 0x00007f966dc22a0a dispatch_event.isra.0 (libwayland-client.so.0 + 0x6a0a)
                                                     #13 0x00007f966dc2431c wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x831c)
                                                     #14 0x0000000000422bdb xwl_read_events (Xwayland + 0x22bdb)
                                                     #15 0x0000000000563051 ospoll_wait (Xwayland + 0x163051)
                                                     #16 0x000000000055c8d3 WaitForSomething (Xwayland + 0x15c8d3)
                                                     #17 0x000000000048fa2a Dispatch (Xwayland + 0x8fa2a)
                                                     #18 0x0000000000493c94 dix_main (Xwayland + 0x93c94)
                                                     #19 0x00007f966d44c237 __libc_start_call_main (libc.so.6 + 0x29237)
                                                     #20 0x00007f966d44c2f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                                                     #21 0x000000000041b521 _start (Xwayland + 0x1b521)
                                                     
                                                     Stack trace of thread 1712:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1711:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1710:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1716:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1713:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1722:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1721:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1717:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1714:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1715:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1718:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1719:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     
                                                     Stack trace of thread 1720:
                                                     #0  0x00007f966d4a5cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                                                     #1  0x00007f966d4a84f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                                                     #2  0x00007f966b3457cb util_queue_thread_func (radeonsi_dri.so + 0xbb7cb)
                                                     #3  0x00007f966b345417 impl_thrd_routine (radeonsi_dri.so + 0xbb417)
                                                     #4  0x00007f966d4a8ff2 start_thread (libc.so.6 + 0x85ff2)
                                                     #5  0x00007f966d52bbfc __clone3 (libc.so.6 + 0x108bfc)
                                                     ELF object binary architecture: AMD x86-64
maj 31 15:24:58 obikawa-acer xembedsniproxy[1787]: The X11 connection broke (error 1). Did the X11 server die?
maj 31 15:24:58 obikawa-acer gmenudbusmenuproxy[1784]: The X11 connection broke (error 1). Did the X11 server die?
maj 31 15:24:58 obikawa-acer ksmserver[1744]: The X11 connection broke (error 1). Did the X11 server die?
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-xembedsniproxy.service: Main process exited, code=exited, status=1/FAILURE
maj 31 15:24:58 obikawa-acer kded5[1746]: Service  ":1.44" unregistered
maj 31 15:24:58 obikawa-acer kwin_wayland_wrapper[1646]: kwin_xwl: Xwayland process crashed
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-xembedsniproxy.service: Failed with result 'exit-code'.
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-gmenudbusmenuproxy.service: Main process exited, code=exited, status=1/FAILURE
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-gmenudbusmenuproxy.service: Failed with result 'exit-code'.
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-ksmserver.service: Main process exited, code=exited, status=1/FAILURE
maj 31 15:24:58 obikawa-acer systemd[1595]: plasma-ksmserver.service: Failed with result 'exit-code'.
```

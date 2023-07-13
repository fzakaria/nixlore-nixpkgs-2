From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Thu, 13 Jul 2023 11:14:49 +0000
Message-ID: <237978.c1634059665@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1634059665
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New crashlog with coredumpctl as suggested in matrix:
```
❯ coredumpctl gdb code
           PID: 213380 (code)
           UID: 1000 (sebtm)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2023-07-13 13:11:07 CEST (4s ago)
  Command Line: $'/nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations'
    Executable: /nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code
 Control Group: /user.slice/user-1000.slice/session-3.scope
          Unit: session-3.scope
         Slice: user-1000.slice
       Session: 3
     Owner UID: 1000 (sebtm)
       Boot ID: b5e8a12e80e74b5698ad0a7ebc709ef5
    Machine ID: 888615366c544719adb676db6f018268
      Hostname: bsPF1201
       Storage: /var/lib/systemd/coredump/core.code.1000.b5e8a12e80e74b5698ad0a7ebc709ef5.213380.1689246667000000.zst (present)
  Size on Disk: 10.7M
       Message: Process 213380 (code) of user 1000 dumped core.

                Module libxkbfile.so.1 without build-id.
                Module keymapping.node without build-id.
                Module vscode-sqlite3.node without build-id.
                Module spdlog.node without build-id.
                Module vscode-policy-watcher.node without build-id.
                Module libudev.so.1 without build-id.
                Module libdconfsettings.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.2 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libcap.so.2 without build-id.
                Module libpcre.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libEGL.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libatspi.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libdbus-1.so.3 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libatk-1.0.so.0 without build-id.
                Module libnspr4.so without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Stack trace of thread 213380:
                #0  0x00005596565f0906 n/a (code + 0x893e906)
                #1  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #2  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #3  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #4  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #5  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #6  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #7  0x00005596565f0a0c n/a (code + 0x893ea0c)
                #8  0x00005596565efb60 n/a (code + 0x893db60)
                #9  0x00005596565f0c22 n/a (code + 0x893ec22)
                #10 0x0000559656608cde n/a (code + 0x8956cde)
                #11 0x0000559656634df7 n/a (code + 0x8982df7)
                #12 0x000055965410bead n/a (code + 0x6459ead)
                #13 0x000055965410dcb7 n/a (code + 0x645bcb7)
                #14 0x000055964fdcc3be n/a (code + 0x211a3be)
                #15 0x00005596506f25a9 n/a (code + 0x2a405a9)
                #16 0x00005596506f3f3e n/a (code + 0x2a41f3e)
                #17 0x00005596506efe4e n/a (code + 0x2a3de4e)
                #18 0x00005596507013e5 n/a (code + 0x2a4f3e5)
                #19 0x000055964fbf0285 n/a (code + 0x1f3e285)
                #20 0x000055964fbef7d9 n/a (code + 0x1f3d7d9)
                #21 0x0000559653b029e7 n/a (code + 0x5e509e7)
                #22 0x0000559653b00eea n/a (code + 0x5e4eeea)
                #23 0x0000559653b0095d wl_display_dispatch_queue_pending (code + 0x5e4e95d)
                #24 0x00005596506da1b6 n/a (code + 0x2a281b6)
                #25 0x000055965070de7d n/a (code + 0x2a5be7d)
                #26 0x00007fd124116d7d g_main_context_dispatch (libglib-2.0.so.0 + 0x5dd7d)
                #27 0x00007fd124117028 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e028)
                #28 0x00007fd1241170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #29 0x0000559652b0e025 n/a (code + 0x4e5c025)
                #30 0x0000559652b6c66c n/a (code + 0x4eba66c)
                #31 0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #32 0x0000559651cc903f n/a (code + 0x401703f)
                #33 0x0000559651ccaf62 n/a (code + 0x4018f62)
                #34 0x0000559651cc677d n/a (code + 0x401477d)
                #35 0x000055964feee014 n/a (code + 0x223c014)
                #36 0x000055964feef431 n/a (code + 0x223d431)
                #37 0x000055964feef1e2 n/a (code + 0x223d1e2)
                #38 0x000055964feec3e2 n/a (code + 0x223a3e2)
                #39 0x000055964feecb15 n/a (code + 0x223ab15)
                #40 0x000055964fc4723d n/a (code + 0x1f9523d)
                #41 0x00007fd122d04ace __libc_start_call_main (libc.so.6 + 0x23ace)
                #42 0x00007fd122d04b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                #43 0x000055964f8dc02a _start (code + 0x1c2a02a)

                Stack trace of thread 213413:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84abd n/a (code + 0x4ed2abd)
                #7  0x0000559652b8497b n/a (code + 0x4ed297b)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213388:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x0000559652ced5d4 n/a (code + 0x503b5d4)
                #2  0x0000559652ceb2ff n/a (code + 0x50392ff)
                #3  0x0000559652bbd87a n/a (code + 0x4f0b87a)
                #4  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #5  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #6  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #7  0x0000559652b760bd n/a (code + 0x4ec40bd)
                #8  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #9  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #10 0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213393:
                #0  0x00007fd122dd5787 __libc_pread (libc.so.6 + 0xf4787)
                #1  0x0000559652b9ecd4 n/a (code + 0x4eeccd4)
                #2  0x0000559652f578cc n/a (code + 0x52a58cc)
                #3  0x0000559652f43715 n/a (code + 0x5291715)
                #4  0x0000559652b882b9 n/a (code + 0x4ed62b9)
                #5  0x0000559652b884ca n/a (code + 0x4ed64ca)
                #6  0x0000559652b4dc46 n/a (code + 0x4e9bc46)
                #7  0x0000559652b7ca1b n/a (code + 0x4ecaa1b)
                #8  0x0000559652b7c9c0 n/a (code + 0x4eca9c0)
                #9  0x0000559652b7c5eb n/a (code + 0x4eca5eb)
                #10 0x0000559652b7c26e n/a (code + 0x4eca26e)
                #11 0x0000559652b84d15 n/a (code + 0x4ed2d15)
                #12 0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #13 0x0000559652b84971 n/a (code + 0x4ed2971)
                #14 0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #15 0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #16 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213387:
                #0  0x00007fd122db2af7 wait4 (libc.so.6 + 0xd1af7)
                #1  0x0000559652ba8485 n/a (code + 0x4ef6485)
                #2  0x0000559652ba5710 n/a (code + 0x4ef3710)
                #3  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213394:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055964fc4488b n/a (code + 0x1f9288b)
                #2  0x000055964fc36320 uv_run (code + 0x1f84320)
                #3  0x00005596567a72b2 n/a (code + 0x8af52b2)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213395:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x00005596567a506e n/a (code + 0x8af306e)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213381:
                #0  0x00007fd122ddb77f __poll (libc.so.6 + 0xfa77f)
                #1  0x00005596522bd0b4 n/a (code + 0x460b0b4)
                #2  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #3  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213389:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213411:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84be7 n/a (code + 0x4ed2be7)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213416:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055964fdd429d n/a (code + 0x212229d)
                #2  0x000055964fd9fc87 n/a (code + 0x20edc87)
                #3  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213392:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x0000559652ba9ca1 n/a (code + 0x4ef7ca1)
                #3  0x0000559652baa43a n/a (code + 0x4ef843a)
                #4  0x0000559652b0db4b n/a (code + 0x4e5bb4b)
                #5  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #6  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #7  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #8  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #9  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #10 0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213409:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213400:
                #0  0x00007fd122ddb77f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007fd124116f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007fd1241170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #3  0x00007fd124117101 glib_worker_main (libglib-2.0.so.0 + 0x5e101)
                #4  0x00007fd12414364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213391:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x0000559652ced5d4 n/a (code + 0x503b5d4)
                #2  0x0000559652ceb2ff n/a (code + 0x50392ff)
                #3  0x0000559652bbd7cb n/a (code + 0x4f0b7cb)
                #4  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #5  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #6  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #7  0x0000559651ccbd0f n/a (code + 0x4019d0f)
                #8  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #9  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #10 0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213398:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d6ea70 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x8da70)
                #2  0x000055964fc41b00 uv_sem_wait (code + 0x1f8fb00)
                #3  0x000055965681bb6d n/a (code + 0x8b69b6d)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213419:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x000055964fc32a78 n/a (code + 0x1f80a78)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213390:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213402:
                #0  0x00007fd122ddb77f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007fd124116f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007fd1241172df g_main_loop_run (libglib-2.0.so.0 + 0x5e2df)
                #3  0x00007fd123ff09b6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1229b6)
                #4  0x00007fd12414364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213396:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x00005596567a506e n/a (code + 0x8af306e)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213420:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x000055964fc32a78 n/a (code + 0x1f80a78)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213415:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x0000559652ba9ca1 n/a (code + 0x4ef7ca1)
                #3  0x0000559652baa43a n/a (code + 0x4ef843a)
                #4  0x0000559652b0db4b n/a (code + 0x4e5bb4b)
                #5  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #6  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #7  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #8  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #9  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #10 0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213397:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x00005596567a506e n/a (code + 0x8af306e)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213404:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a8d n/a (code + 0x4ed2a8d)
                #7  0x0000559652b84985 n/a (code + 0x4ed2985)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213399:
                #0  0x00007fd122de0d8d syscall (libc.so.6 + 0xffd8d)
                #1  0x00007fd1241708bf g_cond_wait (libglib-2.0.so.0 + 0xb78bf)
                #2  0x00007fd1240e101b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2801b)
                #3  0x00007fd124143c92 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ac92)
                #4  0x00007fd12414364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213483:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x0000559652ced5d4 n/a (code + 0x503b5d4)
                #2  0x0000559652ceb2ff n/a (code + 0x50392ff)
                #3  0x0000559652bbd87a n/a (code + 0x4f0b87a)
                #4  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #5  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #6  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #7  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213410:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213451:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a8d n/a (code + 0x4ed2a8d)
                #7  0x0000559652b84985 n/a (code + 0x4ed2985)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213414:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x0000559652ba9ca1 n/a (code + 0x4ef7ca1)
                #3  0x0000559653cd5faa n/a (code + 0x6023faa)
                #4  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213401:
                #0  0x00007fd122de0d8d syscall (libc.so.6 + 0xffd8d)
                #1  0x00007fd1241709fc g_cond_wait_until (libglib-2.0.so.0 + 0xb79fc)
                #2  0x00007fd1240e0ff1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x27ff1)
                #3  0x00007fd124143ff2 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8aff2)
                #4  0x00007fd12414364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213403:
                #0  0x00007fd122ddb77f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007fd124116f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007fd1241170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #3  0x00007fd0cc3a088d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb88d)
                #4  0x00007fd12414364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213492:
                #0  0x00007fd122dddf2c __select (libc.so.6 + 0xfcf2c)
                #1  0x00007fd0c26e74d7 _ZN15vscode_keyboard15ListenToXEventsEPv (keymapping.node + 0xd4d7)
                #2  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #3  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213406:
                #0  0x00007fd122de8dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x0000559652ced5d4 n/a (code + 0x503b5d4)
                #2  0x0000559652ceb2ff n/a (code + 0x50392ff)
                #3  0x0000559652bbd87a n/a (code + 0x4f0b87a)
                #4  0x0000559652b6c66c n/a (code + 0x4eba66c)
                #5  0x0000559652b2fc18 n/a (code + 0x4e7dc18)
                #6  0x0000559652b8b448 n/a (code + 0x4ed9448)
                #7  0x0000559652b8b5e1 n/a (code + 0x4ed95e1)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213408:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d664bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x0000559652ba9de2 n/a (code + 0x4ef7de2)
                #3  0x0000559652baa828 n/a (code + 0x4ef8828)
                #4  0x0000559652b842d8 n/a (code + 0x4ed22d8)
                #5  0x0000559652b84df2 n/a (code + 0x4ed2df2)
                #6  0x0000559652b84a5d n/a (code + 0x4ed2a5d)
                #7  0x0000559652b84971 n/a (code + 0x4ed2971)
                #8  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #9  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213407:
                #0  0x00007fd122dd774c read (libc.so.6 + 0xf674c)
                #1  0x000055964fdc629e n/a (code + 0x211429e)
                #2  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #3  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213422:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x000055964fc32a78 n/a (code + 0x1f80a78)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213412:
                #0  0x00007fd122ddb77f __poll (libc.so.6 + 0xfa77f)
                #1  0x0000559652bb1781 n/a (code + 0x4eff781)
                #2  0x0000559652bae2b4 n/a (code + 0x4efc2b4)
                #3  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)

                Stack trace of thread 213424:
                #0  0x00007fd122d639e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007fd122d661d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055964fc41cc9 uv_cond_wait (code + 0x1f8fcc9)
                #3  0x000055964fc32a78 n/a (code + 0x1f80a78)
                #4  0x00007fd122d66dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007fd122de89b0 __clone3 (libc.so.6 + 0x1079b0)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 13.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code...
(No debugging symbols found in /nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code)

warning: Can't open file /dev/shm/.org.chromium.Chromium.712H5Q (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.UoCVmo (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.yhksfd (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.nSC9ht (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.2xw0n7 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.o1uLiQ (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.tJfX5n (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.HAcRgt (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.xNW283 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.pasGYs (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.J5OUQW (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.Y2YliE (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.Ntlg9P (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.bMWdJw (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.IteOzc (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.12EGxI (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.0H9SnJ (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:wayland-cursor (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.6m40lb (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.KiUtG5 (deleted) during file-backed mapping note processing

warning: Can't open file /dev/shm/.org.chromium.Chromium.ly6Zw7 (deleted) during file-backed mapping note processing
[New LWP 213380]
[New LWP 213413]
[New LWP 213388]
[New LWP 213393]
[New LWP 213387]
[New LWP 213394]
[New LWP 213395]
[New LWP 213381]
[New LWP 213389]
[New LWP 213411]
[New LWP 213416]
[New LWP 213392]
[New LWP 213409]
[New LWP 213400]
[New LWP 213391]
[New LWP 213398]
[New LWP 213419]
[New LWP 213390]
[New LWP 213402]
[New LWP 213396]
[New LWP 213420]
[New LWP 213415]
[New LWP 213397]
[New LWP 213404]
[New LWP 213399]
[New LWP 213483]
[New LWP 213410]
[New LWP 213451]
[New LWP 213414]
[New LWP 213401]
[New LWP 213403]
[New LWP 213492]
[New LWP 213406]
[New LWP 213408]
--Type <RET> for more, q to quit, c to continue without paging--
[New LWP 213407]
[New LWP 213422]
[New LWP 213412]
[New LWP 213424]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/libthread_db.so.1".
Core was generated by `/nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code --ozo'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00005596565f0906 in ?? ()
[Current thread is 1 (Thread 0x7fd121c8bc00 (LWP 213380))]
(gdb) r
Starting program: /nix/store/psnv3zj6h46kqwjarpn86hbsgwikrpck-vscode-1.80.0/lib/vscode/code
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/3n58xw4373jp0ljirf06d8077j15pc4j-glibc-2.37-8/lib/libthread_db.so.1".
[New Thread 0x7fffe73ff6c0 (LWP 213846)]
[Detaching after fork from child process 213847]
[Detaching after fork from child process 213848]
[Detaching after fork from child process 213849]
[New Thread 0x7fffe6bfe6c0 (LWP 213852)]
[New Thread 0x7fffe63fd6c0 (LWP 213853)]
[New Thread 0x7fffe5bfc6c0 (LWP 213854)]
[New Thread 0x7fffe53fb6c0 (LWP 213855)]
[New Thread 0x7fffe4bfa6c0 (LWP 213856)]
[New Thread 0x7fffe43f96c0 (LWP 213857)]
[New Thread 0x7fffe3bf86c0 (LWP 213858)]
[New Thread 0x7fffe33f76c0 (LWP 213859)]
[New Thread 0x7fffe2bf66c0 (LWP 213860)]
[New Thread 0x7fffe23f56c0 (LWP 213861)]
[New Thread 0x7fffe1bf46c0 (LWP 213862)]
[New Thread 0x7ffff54006c0 (LWP 213863)]
[New Thread 0x7fffa13946c0 (LWP 213864)]
[New Thread 0x7fffa0b936c0 (LWP 213865)]
[Thread 0x7fffa0b936c0 (LWP 213865) exited]
[New Thread 0x7fffa0b936c0 (LWP 213866)]
[New Thread 0x7fffa03426c0 (LWP 213867)]
[New Thread 0x7fff9fbff6c0 (LWP 213868)]
[New Thread 0x7fff9f3fe6c0 (LWP 213869)]
[New Thread 0x7fff9ebfd6c0 (LWP 213870)]
[New Thread 0x7fff9e3fc6c0 (LWP 213871)]
[New Thread 0x7fff9dbfb6c0 (LWP 213874)]
[New Thread 0x7fff9d3fa6c0 (LWP 213875)]
[New Thread 0x7fff9cbf96c0 (LWP 213876)]
[New Thread 0x7fff9c3f86c0 (LWP 213877)]
[New Thread 0x7fff9bbf76c0 (LWP 213878)]
[New Thread 0x7fff9b3f66c0 (LWP 213879)]
[Detaching after fork from child process 213903]
[New Thread 0x7fff9abf56c0 (LWP 213904)]
[New Thread 0x7fff9a3f46c0 (LWP 213925)]
[New Thread 0x7fff99bf36c0 (LWP 213926)]
[New Thread 0x7fff993f26c0 (LWP 213927)]
[New Thread 0x7fff98bf16c0 (LWP 213929)]
[Detaching after fork from child process 213938]
[main 2023-07-13T11:11:14.843Z] update#setState idle
[New Thread 0x7fff980236c0 (LWP 213940)]
[New Thread 0x7fff96dc26c0 (LWP 213959)]
[New Thread 0x7fff95aaf6c0 (LWP 213961)]
[New Thread 0x7fff952ae6c0 (LWP 213960)]
[New Thread 0x7fff965c16c0 (LWP 213975)]
[Detaching after fork from child process 214000]
[Detaching after fork from child process 214001]
[Detaching after fork from child process 214002]
[Detaching after fork from child process 214081]
[New Thread 0x7fff94aad6c0 (LWP 214113)]
[New Thread 0x7fff942ac6c0 (LWP 214114)]
[Thread 0x7fff94aad6c0 (LWP 214113) exited]
[Thread 0x7fff942ac6c0 (LWP 214114) exited]
[New Thread 0x7fff942ac6c0 (LWP 214115)]
[New Thread 0x7fff94aad6c0 (LWP 214116)]
[Thread 0x7fff942ac6c0 (LWP 214115) exited]
[Thread 0x7fff94aad6c0 (LWP 214116) exited]
[Thread 0x7fff993f26c0 (LWP 213927) exited]
[213872:0713/131131.292694:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[213872:0713/131131.309289:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[213872:0713/131140.941880:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
[main 2023-07-13T11:11:44.844Z] update#setState checking for updates
[main 2023-07-13T11:11:44.884Z] update#setState idle
[Thread 0x7fff95aaf6c0 (LWP 213961) exited]
[Thread 0x7fff952ae6c0 (LWP 213960) exited]
[Thread 0x7fffe4bfa6c0 (LWP 213856) exited]
[Thread 0x7fffe5bfc6c0 (LWP 213854) exited]
[Thread 0x7fff9fbff6c0 (LWP 213868) exited]
[Thread 0x7fff96dc26c0 (LWP 213959) exited]
[New Thread 0x7fff96dc26c0 (LWP 260612)]
[New Thread 0x7fff9fbff6c0 (LWP 260618)]


[Thread 0x7fff9fbff6c0 (LWP 260618) exited]
[Thread 0x7fffe53fb6c0 (LWP 213855) exited]
[New Thread 0x7fffe53fb6c0 (LWP 306713)]
[New Thread 0x7fff9fbff6c0 (LWP 306719)]
```

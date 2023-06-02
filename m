From: "jevy" <jevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovide couldn't be launched by a desktop launcher in sway-wm
Date: Fri, 02 Jun 2023 10:40:01 +0000
Message-ID: <232030.c1573522942@nixpkgs.nixlore.dev>
In-Reply-To: <232030@nixpkgs.nixlore.dev>
References: <232030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232030#issuecomment-1573522942
X-GitHub-Login: jevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue when upgrading to `23.05`, I checked `journalctl -r` as @teto suggested. See below:
```
Jun 02 06:38:26 framework systemd-coredump[26328]: [🡕] Process 26303 (.neovide-wrappe) of user 1000 dumped core.
                                                   
                                                   Module libffi.so.8 without build-id.
                                                   Module libbrotlicommon.so.1 without build-id.
                                                   Module libexpat.so.1 without build-id.
                                                   Module libbrotlidec.so.1 without build-id.
                                                   Module libpng16.so.16 without build-id.
                                                   Module libbz2.so.1 without build-id.
                                                   Module libz.so.1 without build-id.
                                                   Module libgcc_s.so.1 without build-id.
                                                   Module libfreetype.so.6 without build-id.
                                                   Module libfontconfig.so.1 without build-id.
                                                   Module libstdc++.so.6 without build-id.
                                                   Module .neovide-wrapped without build-id.
                                                   Stack trace of thread 26303:
                                                   #0  0x00007f8d378fdadc __pthread_kill_implementation (libc.so.6 + 0x87adc)
                                                   #1  0x00007f8d378aecb6 raise (libc.so.6 + 0x38cb6)
                                                   #2  0x00007f8d378988ba abort (libc.so.6 + 0x228ba)
                                                   #3  0x000055997cb86aa4 n/a (.neovide-wrapped + 0x2afaa4)
                                                   #4  0x00007f8d3738f98a wl_closure_dispatch (libwayland-client.so + 0xa98a)
                                                   #5  0x00007f8d3738bb71 dispatch_event.isra.0 (libwayland-client.so + 0x6b71)
                                                   #6  0x00007f8d3738d524 wl_display_dispatch_queue_pending (libwayland-client.so + 0x8524)
                                                   #7  0x00007f8d3738dadf wl_display_roundtrip_queue (libwayland-client.so + 0x8adf)
                                                   #8  0x000055997cc6f985 n/a (.neovide-wrapped + 0x398985)
                                                   #9  0x000055997c9b1816 n/a (.neovide-wrapped + 0xda816)
                                                   #10 0x000055997ca4db06 n/a (.neovide-wrapped + 0x176b06)
                                                   #11 0x000055997ca67cf3 n/a (.neovide-wrapped + 0x190cf3)
                                                   #12 0x000055997ca4c56a n/a (.neovide-wrapped + 0x17556a)
                                                   #13 0x00007f8d37899ace __libc_start_call_main (libc.so.6 + 0x23ace)
                                                   #14 0x00007f8d37899b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                                                   #15 0x000055997c97c625 n/a (.neovide-wrapped + 0xa5625)
                                                   
                                                   Stack trace of thread 26320:
                                                   #0  0x00007f8d37975d8d syscall (libc.so.6 + 0xffd8d)
                                                   #1  0x000055997cb618f9 n/a (.neovide-wrapped + 0x28a8f9)
                                                   #2  0x000055997cc155e0 n/a (.neovide-wrapped + 0x33e5e0)
```

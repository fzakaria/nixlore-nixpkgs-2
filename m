From: "Weathercold" <Weathercold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix IME for electron apps
Date: Thu, 31 Aug 2023 19:51:49 +0000
Message-ID: <239392.c1701693562@nixpkgs.nixlore.dev>
In-Reply-To: <239392@nixpkgs.nixlore.dev>
References: <239392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239392#issuecomment-1701693562
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested English, French, Pinyin and Mozc on Plasma Wayland. VSCode and Whalebird now function properly, but Obsidian crashes when using Mozc.

```
           PID: 35414 (.electron-wrapp)
           UID: 1000 (weathercold)
           GID: 100 (users)
        Signal: 4 (ILL)
     Timestamp: Thu 2023-08-31 15:50:48 EDT (9min ago)
  Command Line: $'/nix/store/arn7x0zyd059124w3w60q1zxqwiqx5fw-electron-24.5.1/lib/electron/.electron-wrapped --ozone-platform=wayland --enable-wayland-ime /nix/store/xp2fqlx64wwwhjg7wzggrjl0qac09qkc-obsidian-1.3.5/share/obsidian/app.asar'
    Executable: /nix/store/arn7x0zyd059124w3w60q1zxqwiqx5fw-electron-24.5.1/lib/electron/.electron-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-9200e074eaeb4591ba8ecd642822302d.scope
          Unit: user@1000.service
     User Unit: app-org.kde.konsole-9200e074eaeb4591ba8ecd642822302d.scope
         Slice: user-1000.slice
     Owner UID: 1000 (weathercold)
       Boot ID: 6f7719081def4b95adcff19fe53f62ed
    Machine ID: 70fdd1335df048de80378705202c40ca
      Hostname: nixos-inspiron7405
       Storage: /var/lib/systemd/coredump/core.\x2eelectron-wrapp.1000.6f7719081def4b95adcff19fe53f62ed.35414.1693511448000000.zst (present)
  Size on Disk: 10.1M
       Message: Process 35414 (.electron-wrapp) of user 1000 dumped core.
                
                Module libnssckbi.so without build-id.
                Module libfreeblpriv3.so without build-id.
                Module libsoftokn3.so without build-id.
                Module libwindow-decorations-gtk-module.so without build-id.
                Module libcolorreload-gtk-module.so without build-id.
                Module libudev.so.1 without build-id.
                Module libdconfsettings.so without build-id.
                Module libncursesw.so.6 without build-id.
                Module libstdc++.so.6 without build-id.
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
                Module libgmp.so.10 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libnettle.so.8 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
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
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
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
                Module libcups.so.2 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libatk-1.0.so.0 without build-id.
                Module libnspr4.so without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Stack trace of thread 35414:
                #0  0x000055c7ab43cbcb n/a (.electron-wrapped + 0x65edbcb)
                #1  0x000055c7a7c91427 n/a (.electron-wrapped + 0x2e42427)
                #2  0x000055c7a7cb5ccd n/a (.electron-wrapped + 0x2e66ccd)
                #3  0x000055c7a7123695 n/a (.electron-wrapped + 0x22d4695)
                #4  0x000055c7a7122be9 n/a (.electron-wrapped + 0x22d3be9)
                #5  0x000055c7ab42cba7 n/a (.electron-wrapped + 0x65ddba7)
                #6  0x000055c7ab42b09a n/a (.electron-wrapped + 0x65dc09a)
                #7  0x000055c7ab42ab0d wl_display_dispatch_queue_pending (.electron-wrapped + 0x65dbb0d)
                #8  0x000055c7a7cc8536 n/a (.electron-wrapped + 0x2e79536)
                #9  0x000055c7a7cc8dfd n/a (.electron-wrapped + 0x2e79dfd)
                #10 0x00007f2c60916d7d g_main_context_dispatch (libglib-2.0.so.0 + 0x5dd7d)
                #11 0x00007f2c60917028 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e028)
                #12 0x00007f2c609170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #13 0x000055c7aa4ba285 n/a (.electron-wrapped + 0x566b285)
                #14 0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #15 0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #16 0x000055c7a957dd3f n/a (.electron-wrapped + 0x472ed3f)
                #17 0x000055c7a957fb32 n/a (.electron-wrapped + 0x4730b32)
                #18 0x000055c7a957b379 n/a (.electron-wrapped + 0x472c379)
                #19 0x000055c7a744c324 n/a (.electron-wrapped + 0x25fd324)
                #20 0x000055c7a744d74f n/a (.electron-wrapped + 0x25fe74f)
                #21 0x000055c7a744d509 n/a (.electron-wrapped + 0x25fe509)
                #22 0x000055c7a744a919 n/a (.electron-wrapped + 0x25fb919)
                #23 0x000055c7a744ad05 n/a (.electron-wrapped + 0x25fbd05)
                #24 0x000055c7a71836cd n/a (.electron-wrapped + 0x23346cd)
                #25 0x00007f2c5f431ace __libc_start_call_main (libc.so.6 + 0x23ace)
                #26 0x00007f2c5f431b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
                #27 0x000055c7a6df702a _start (.electron-wrapped + 0x1fa802a)
                
                Stack trace of thread 37640:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4934bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x000055c7aa48cf33 n/a (.electron-wrapped + 0x563df33)
                #3  0x000055c7aa4b6e67 n/a (.electron-wrapped + 0x5667e67)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa4739d6 n/a (.electron-wrapped + 0x56249d6)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa47427d n/a (.electron-wrapped + 0x562527d)
                #8  0x000055c7aa474192 n/a (.electron-wrapped + 0x5625192)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37639:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7aa5da734 n/a (.electron-wrapped + 0x578b734)
                #2  0x000055c7aa5d845f n/a (.electron-wrapped + 0x578945f)
                #3  0x000055c7aa4b1efc n/a (.electron-wrapped + 0x5662efc)
                #4  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #5  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #6  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #7  0x000055c7aa4645bd n/a (.electron-wrapped + 0x56155bd)
                #8  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37684:
                #0  0x00007f2c5f50877f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007f2c60916f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007f2c609170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #3  0x00007f2c5053588d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb88d)
                #4  0x00007f2c6094364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37638:
                #0  0x00007f2c5f4dfaf7 wait4 (libc.so.6 + 0xd1af7)
                #1  0x000055c7aa4ad339 n/a (.electron-wrapped + 0x565e339)
                #2  0x000055c7aa4acfb0 n/a (.electron-wrapped + 0x565dfb0)
                #3  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37641:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7aa4b6e56 n/a (.electron-wrapped + 0x5667e56)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa473a29 n/a (.electron-wrapped + 0x5624a29)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa4742ad n/a (.electron-wrapped + 0x56252ad)
                #8  0x000055c7aa47419c n/a (.electron-wrapped + 0x562519c)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37644:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7aa4b6e56 n/a (.electron-wrapped + 0x5667e56)
                #4  0x000055c7aa438158 n/a (.electron-wrapped + 0x55e9158)
                #5  0x000055c7aa3f98b6 n/a (.electron-wrapped + 0x55aa8b6)
                #6  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #7  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #8  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #9  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #10 0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #11 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #12 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37632:
                #0  0x00007f2c5f50877f __poll (libc.so.6 + 0xfa77f)
                #1  0x000055c7a9bb1ee4 n/a (.electron-wrapped + 0x4d62ee4)
                #2  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #3  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37681:
                #0  0x00007f2c5f50877f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007f2c60916f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007f2c609170bc g_main_context_iteration (libglib-2.0.so.0 + 0x5e0bc)
                #3  0x00007f2c60917101 glib_worker_main (libglib-2.0.so.0 + 0x5e101)
                #4  0x00007f2c6094364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37702:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7aa4b6e56 n/a (.electron-wrapped + 0x5667e56)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa473a29 n/a (.electron-wrapped + 0x5624a29)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa4742ad n/a (.electron-wrapped + 0x56252ad)
                #8  0x000055c7aa47419c n/a (.electron-wrapped + 0x562519c)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37649:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f49ba70 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0x8da70)
                #2  0x000055c7a717df90 uv_sem_wait (.electron-wrapped + 0x232ef90)
                #3  0x000055c7ae3bb6cd n/a (.electron-wrapped + 0x956c6cd)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37697:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7aa4b6e56 n/a (.electron-wrapped + 0x5667e56)
                #4  0x000055c7aa438158 n/a (.electron-wrapped + 0x55e9158)
                #5  0x000055c7aa3f98b6 n/a (.electron-wrapped + 0x55aa8b6)
                #6  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #7  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #8  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #9  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #10 0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #11 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #12 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37645:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7a7180d95 n/a (.electron-wrapped + 0x2331d95)
                #2  0x000055c7a71727f6 uv_run (.electron-wrapped + 0x23237f6)
                #3  0x000055c7ae320a72 n/a (.electron-wrapped + 0x94d1a72)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37648:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7a717e159 uv_cond_wait (.electron-wrapped + 0x232f159)
                #3  0x000055c7ae31e65e n/a (.electron-wrapped + 0x94cf65e)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37680:
                #0  0x00007f2c5f50dd8d syscall (libc.so.6 + 0xffd8d)
                #1  0x00007f2c609708bf g_cond_wait (libglib-2.0.so.0 + 0xb78bf)
                #2  0x00007f2c608e101b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2801b)
                #3  0x00007f2c60943c92 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ac92)
                #4  0x00007f2c6094364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37687:
                #0  0x00007f2c5f50474c read (libc.so.6 + 0xf674c)
                #1  0x000055c7a7314d9e n/a (.electron-wrapped + 0x24c5d9e)
                #2  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #3  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37643:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7aa5da734 n/a (.electron-wrapped + 0x578b734)
                #2  0x000055c7aa5d845f n/a (.electron-wrapped + 0x578945f)
                #3  0x000055c7aa4b1efc n/a (.electron-wrapped + 0x5662efc)
                #4  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #5  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #6  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #7  0x000055c7a958093f n/a (.electron-wrapped + 0x473193f)
                #8  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37647:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7a717e159 uv_cond_wait (.electron-wrapped + 0x232f159)
                #3  0x000055c7ae31e65e n/a (.electron-wrapped + 0x94cf65e)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37683:
                #0  0x00007f2c5f50877f __poll (libc.so.6 + 0xfa77f)
                #1  0x00007f2c60916f9e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5df9e)
                #2  0x00007f2c609172df g_main_loop_run (libglib-2.0.so.0 + 0x5e2df)
                #3  0x00007f2c607f09b6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1229b6)
                #4  0x00007f2c6094364d g_thread_proxy (libglib-2.0.so.0 + 0x8a64d)
                #5  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37703:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7aa5da734 n/a (.electron-wrapped + 0x578b734)
                #2  0x000055c7aa5d845f n/a (.electron-wrapped + 0x578945f)
                #3  0x000055c7aa4b1e4d n/a (.electron-wrapped + 0x5662e4d)
                #4  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #5  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #6  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #7  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #8  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #9  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37686:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7aa5da734 n/a (.electron-wrapped + 0x578b734)
                #2  0x000055c7aa5d845f n/a (.electron-wrapped + 0x578945f)
                #3  0x000055c7aa4b1e4d n/a (.electron-wrapped + 0x5662e4d)
                #4  0x000055c7aa45ad4c n/a (.electron-wrapped + 0x560bd4c)
                #5  0x000055c7aa41c3b8 n/a (.electron-wrapped + 0x55cd3b8)
                #6  0x000055c7aa47bd98 n/a (.electron-wrapped + 0x562cd98)
                #7  0x000055c7aa47bf38 n/a (.electron-wrapped + 0x562cf38)
                #8  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #9  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #10 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37642:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4934bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x000055c7aa48cf33 n/a (.electron-wrapped + 0x563df33)
                #3  0x000055c7aa4b6e67 n/a (.electron-wrapped + 0x5667e67)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa4739d6 n/a (.electron-wrapped + 0x56249d6)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa47427d n/a (.electron-wrapped + 0x562527d)
                #8  0x000055c7aa474192 n/a (.electron-wrapped + 0x5625192)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37689:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4934bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x000055c7aa48cf33 n/a (.electron-wrapped + 0x563df33)
                #3  0x000055c7aa4b6e67 n/a (.electron-wrapped + 0x5667e67)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa473a29 n/a (.electron-wrapped + 0x5624a29)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa47427d n/a (.electron-wrapped + 0x562527d)
                #8  0x000055c7aa474192 n/a (.electron-wrapped + 0x5625192)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37694:
                #0  0x00007f2c5f50877f __poll (libc.so.6 + 0xfa77f)
                #1  0x000055c7aa490221 n/a (.electron-wrapped + 0x5641221)
                #2  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #3  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37696:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7ab5e55c3 n/a (.electron-wrapped + 0x67965c3)
                #4  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #5  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #6  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37695:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7aa48ce36 n/a (.electron-wrapped + 0x563de36)
                #3  0x000055c7aa4b6e56 n/a (.electron-wrapped + 0x5667e56)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa473a29 n/a (.electron-wrapped + 0x5624a29)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa4742dd n/a (.electron-wrapped + 0x56252dd)
                #8  0x000055c7aa4741a6 n/a (.electron-wrapped + 0x56251a6)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37699:
                #0  0x00007f2c5f515dc6 epoll_wait (libc.so.6 + 0x107dc6)
                #1  0x000055c7a7322d8d n/a (.electron-wrapped + 0x24d3d8d)
                #2  0x000055c7a72ee617 n/a (.electron-wrapped + 0x249f617)
                #3  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #4  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37646:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4931d8 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x851d8)
                #2  0x000055c7a717e159 uv_cond_wait (.electron-wrapped + 0x232f159)
                #3  0x000055c7ae31e65e n/a (.electron-wrapped + 0x94cf65e)
                #4  0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #5  0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                
                Stack trace of thread 37688:
                #0  0x00007f2c5f4909e6 __futex_abstimed_wait_common (libc.so.6 + 0x829e6)
                #1  0x00007f2c5f4934bc pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x854bc)
                #2  0x000055c7aa48cf33 n/a (.electron-wrapped + 0x563df33)
                #3  0x000055c7aa4b6e67 n/a (.electron-wrapped + 0x5667e67)
                #4  0x000055c7aa4382ca n/a (.electron-wrapped + 0x55e92ca)
                #5  0x000055c7aa4739d6 n/a (.electron-wrapped + 0x56249d6)
                #6  0x000055c7aa474628 n/a (.electron-wrapped + 0x5625628)
                #7  0x000055c7aa47427d n/a (.electron-wrapped + 0x562527d)
                #8  0x000055c7aa474192 n/a (.electron-wrapped + 0x5625192)
                #9  0x000055c7aa48d674 n/a (.electron-wrapped + 0x563e674)
                #10 0x00007f2c5f493dd4 start_thread (libc.so.6 + 0x85dd4)
                #11 0x00007f2c5f5159b0 __clone3 (libc.so.6 + 0x1079b0)
                ELF object binary architecture: AMD x86-64
```

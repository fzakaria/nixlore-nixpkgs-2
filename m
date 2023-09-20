From: "crowod" <crowod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode crash when open new window
Date: Wed, 20 Sep 2023 16:26:55 +0000
Message-ID: <256327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256327
X-GitHub-Login: crowod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I have more than one window in vscode (either by opening a New Window or entering 'code directory_path' in the terminal), vscode will crash and all windows will close.

In the previous version, vscode would randomly crash whenever I opened it. However, in the current version, I hardly experience any crashes when opening the first window.

WM: Hyprland
DE: Hyprland

### Steps To Reproduce
Steps to reproduce the behavior:
1. open a vscode window
2. File -> New Window or use command 'code'
3. all window will crash and close

### Expected behavior
alll windows work normally

### Additional context
this is report of `journalctl -f -p3`
I can 100% reproduce it
```
Process 1055815 (code) of user 1000 dumped core.
                                                  
                                                  Module /nix/store/xpxln7rqi3pq4m0xpnawhxb2gs0mn1s0-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                                                  Module /nix/store/rmgpmxddh2hl3yl43f1kacrpd85cdrs4-bzip2-1.0.8/lib/libbz2.so.1.0.8 without build-id.
                                                  Module /nix/store/4rx3vkkd91wkbhpflsplfga603cp1l1c-zlib-1.3/lib/libz.so.1.3 without build-id.
                                                  Module /nix/store/3wwfqhdym0sbis4bad1may3ll8rki8y1-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.
                                                  Module libgpg-error.so.0 without build-id.
                                                  Module libgcrypt.so.20 without build-id.
                                                  Module libsecret-1.so.0 without build-id.
                                                  Module keytar.node without build-id.
                                                  Module libtasn1.so.6 without build-id.
                                                  Module libnssckbi.so without build-id.
                                                  Module libfreeblpriv3.so without build-id.
                                                  Module libsoftokn3.so without build-id.
                                                  Module libxkbfile.so.1 without build-id.
                                                  Module keymapping.node without build-id.
                                                  Module vscode-sqlite3.node without build-id.
                                                  Module spdlog.node without build-id.
                                                  Module vscode-policy-watcher.node without build-id.
                                                  Module libudev.so.1 without build-id.
                                                  Module libdconfsettings.so without build-id.
                                                  Module libncursesw.so.6 without build-id.
                                                  Module libbrotlicommon.so.1 without build-id.
                                                  Module libGLX.so.0 without build-id.
                                                  Module libdatrie.so.1 without build-id.
                                                  Module libxml2.so.2 without build-id.
                                                  Module libjson-glib-1.0.so.0 without build-id.
                                                  Module libjpeg.so.62 without build-id.
                                                  Module libbrotlidec.so.1 without build-id.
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
                                                  Module libpcre2-8.so.0 without build-id.
                                                  Module libffi.so.8 without build-id.
                                                  Module libGLdispatch.so.0 without build-id.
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
                                                  Module libGLESv2.so.2 without build-id.
                                                  Stack trace of thread 1055815:
                                                  #0  0x0000561655dfe0ca n/a (code + 0x67750ca)
                                                  #1  0x0000561655dd8a94 n/a (code + 0x674fa94)
                                                  #2  0x0000561655de4c30 n/a (code + 0x675bc30)
                                                  #3  0x0000561655ddcd19 n/a (code + 0x6753d19)
                                                  #4  0x0000561655dff896 n/a (code + 0x6776896)
                                                  #5  0x0000561655e0f910 n/a (code + 0x6786910)
                                                  #6  0x0000561655dd923b n/a (code + 0x675023b)
                                                  #7  0x0000561653cac8cd n/a (code + 0x46238cd)
                                                  #8  0x0000561653de3a82 n/a (code + 0x475aa82)
                                                  #9  0x0000561655ddcbb9 n/a (code + 0x6753bb9)
                                                  #10 0x0000561655dff896 n/a (code + 0x6776896)
                                                  #11 0x0000561655e0f910 n/a (code + 0x6786910)
                                                  #12 0x0000561655dd923b n/a (code + 0x675023b)
                                                  #13 0x00005616582287e4 n/a (code + 0x8b9f7e4)
                                                  #14 0x00005616581d3f0f n/a (code + 0x8b4af0f)
                                                  #15 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #16 0x0000561658195907 n/a (code + 0x8b0c907)
                                                  #17 0x00005616581f479d n/a (code + 0x8b6b79d)
                                                  #18 0x000056165184d45e n/a (code + 0x21c445e)
                                                  #19 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #20 0x00005616518528e2 n/a (code + 0x21c98e2)
                                                  #21 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #22 0x00005616581ee684 n/a (code + 0x8b65684)
                                                  #23 0x00005616581ee541 n/a (code + 0x8b65541)
                                                  #24 0x00005616581ee2c8 n/a (code + 0x8b652c8)
                                                  #25 0x00005616581f7a79 n/a (code + 0x8b6ea79)
                                                  #26 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #27 0x00005616582214c1 n/a (code + 0x8b984c1)
                                                  #28 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #29 0x000056165822246d n/a (code + 0x8b9946d)
                                                  #30 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #31 0x0000561658200b6c n/a (code + 0x8b77b6c)
                                                  #32 0x00005616581f7a79 n/a (code + 0x8b6ea79)
                                                  #33 0x00005616581f4836 n/a (code + 0x8b6b836)
                                                  #34 0x00005616581f5512 n/a (code + 0x8b6c512)
                                                  #35 0x000056165820f66e n/a (code + 0x8b8666e)
                                                  #36 0x000056165823d237 n/a (code + 0x8bb4237)
                                                  #37 0x0000561655ded7a7 n/a (code + 0x67647a7)
                                                  #38 0x0000561655def447 n/a (code + 0x6766447)
                                                  #39 0x000056165183805e n/a (code + 0x21af05e)
                                                  #40 0x0000561655defb35 n/a (code + 0x6766b35)
                                                  #41 0x0000561652142c89 n/a (code + 0x2ab9c89)
                                                  #42 0x00005616521428ee n/a (code + 0x2ab98ee)
                                                  #43 0x00005616521426e4 n/a (code + 0x2ab96e4)
                                                  #44 0x0000561652152105 n/a (code + 0x2ac9105)
                                                  #45 0x0000561651647025 n/a (code + 0x1fbe025)
                                                  #46 0x0000561651646579 n/a (code + 0x1fbd579)
                                                  #47 0x0000561655612cc7 n/a (code + 0x5f89cc7)
                                                  #48 0x00005616556111ba n/a (code + 0x5f881ba)
                                                  #49 0x0000561655610c2d wl_display_dispatch_queue_pending (code + 0x5f87c2d)
                                                  #50 0x0000561652165876 n/a (code + 0x2adc876)
                                                  #51 0x000056165216619d n/a (code + 0x2add19d)
                                                  #52 0x00007f8594115ead g_main_context_dispatch (libglib-2.0.so.0 + 0x5dead)
                                                  #53 0x00007f8594116158 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e158)
                                                  #54 0x00007f85941161ec g_main_context_iteration (libglib-2.0.so.0 + 0x5e1ec)
                                                  #55 0x0000561654697c4c n/a (code + 0x500ec4c)
                                                  #56 0x000056165463834c n/a (code + 0x4faf34c)
                                                  #57 0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #58 0x00005616537f2e9f n/a (code + 0x4169e9f)
                                                  #59 0x00005616537f4c82 n/a (code + 0x416bc82)
                                                  #60 0x00005616537f0569 n/a (code + 0x4167569)
                                                  #61 0x0000561651959d04 n/a (code + 0x22d0d04)
                                                  #62 0x000056165195b450 n/a (code + 0x22d2450)
                                                  #63 0x000056165195b25c n/a (code + 0x22d225c)
                                                  
                                                  Stack trace of thread 1055854:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650de6 n/a (code + 0x4fc7de6)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055853:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650de6 n/a (code + 0x4fc7de6)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055851:
                                                  #0  0x00007f8592d3baf7 wait4 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xd1af7)
                                                  #1  0x0000561654689f2a n/a (code + 0x5000f2a)
                                                  #2  0x0000561654689c50 n/a (code + 0x5000c50)
                                                  #3  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055852:
                                                  #0  0x00007f8592d71dc6 epoll_wait (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x107dc6)
                                                  #1  0x00005616547b66b4 n/a (code + 0x512d6b4)
                                                  #2  0x00005616547b43df n/a (code + 0x512b3df)
                                                  #3  0x000056165468ef47 n/a (code + 0x5005f47)
                                                  #4  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #5  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #6  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #7  0x000056165464128d n/a (code + 0x4fb828d)
                                                  #8  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055837:
                                                  #0  0x00007f8592d6477f __poll (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfa77f)
                                                  #1  0x0000561653e43ce4 n/a (code + 0x47bace4)
                                                  #2  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #3  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #4  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055868:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616583c581e n/a (code + 0x8d3c81e)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055856:
                                                  #0  0x00007f8592d71dc6 epoll_wait (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x107dc6)
                                                  #1  0x00005616547b66b4 n/a (code + 0x512d6b4)
                                                  #2  0x00005616547b43df n/a (code + 0x512b3df)
                                                  #3  0x000056165468ee89 n/a (code + 0x5005e89)
                                                  #4  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #5  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #6  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #7  0x00005616537f5a9f n/a (code + 0x416ca9f)
                                                  #8  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055869:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616583c581e n/a (code + 0x8d3c81e)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055857:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x00005616545d68cc n/a (code + 0x4f4d8cc)
                                                  #6  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #7  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #8  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #9  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #10 0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #11 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #12 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055877:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cf7a70 __new_sem_wait_slow64.constprop.0 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x8da70)
                                                  #2  0x00005616516a1510 uv_sem_wait (code + 0x2018510)
                                                  #3  0x0000561658464ead n/a (code + 0x8ddbead)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055866:
                                                  #0  0x00007f8592d71dc6 epoll_wait (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x107dc6)
                                                  #1  0x00005616516a42e5 n/a (code + 0x201b2e5)
                                                  #2  0x0000561651695dc6 uv_run (code + 0x200cdc6)
                                                  #3  0x00005616583c7c42 n/a (code + 0x8d3ec42)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055870:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616583c581e n/a (code + 0x8d3c81e)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055884:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616516924e8 n/a (code + 0x20094e8)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055885:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616516924e8 n/a (code + 0x20094e8)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055886:
                                                  #0  0x00007f8592d69d8d syscall (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xffd8d)
                                                  #1  0x00007f859416fc30 g_cond_wait (libglib-2.0.so.0 + 0xb7c30)
                                                  #2  0x00007f85940e005b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2805b)
                                                  #3  0x00007f8594142e12 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8ae12)
                                                  #4  0x00007f85941427cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
                                                  #5  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #6  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055889:
                                                  #0  0x00007f8592d6477f __poll (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfa77f)
                                                  #1  0x00007f85941160ce g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e0ce)
                                                  #2  0x00007f859411640f g_main_loop_run (libglib-2.0.so.0 + 0x5e40f)
                                                  #3  0x00007f8593fef9f6 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x1229f6)
                                                  #4  0x00007f85941427cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
                                                  #5  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #6  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055855:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x0000561654694726 n/a (code + 0x500b726)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650e39 n/a (code + 0x4fc7e39)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x00005616546516cd n/a (code + 0x4fc86cd)
                                                  #8  0x00005616546515ba n/a (code + 0x4fc85ba)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055902:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cf7a70 __new_sem_wait_slow64.constprop.0 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x8da70)
                                                  #2  0x00005616516a1510 uv_sem_wait (code + 0x2018510)
                                                  #3  0x000056165180cda9 n/a (code + 0x2183da9)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055887:
                                                  #0  0x00007f8592d6477f __poll (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfa77f)
                                                  #1  0x00007f85941160ce g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e0ce)
                                                  #2  0x00007f85941161ec g_main_context_iteration (libglib-2.0.so.0 + 0x5e1ec)
                                                  #3  0x00007f8594116231 glib_worker_main (libglib-2.0.so.0 + 0x5e231)
                                                  #4  0x00007f85941427cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
                                                  #5  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #6  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055897:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x0000561654694726 n/a (code + 0x500b726)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650e39 n/a (code + 0x4fc7e39)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055913:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650de6 n/a (code + 0x4fc7de6)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x00005616546516cd n/a (code + 0x4fc86cd)
                                                  #8  0x00005616546515ba n/a (code + 0x4fc85ba)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055896:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x0000561654694726 n/a (code + 0x500b726)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650e39 n/a (code + 0x4fc7e39)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055888:
                                                  #0  0x00007f8592d69d8d syscall (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xffd8d)
                                                  #1  0x00007f859416fddc g_cond_wait_until (libglib-2.0.so.0 + 0xb7ddc)
                                                  #2  0x00007f85940e0031 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28031)
                                                  #3  0x00007f85940e0621 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x28621)
                                                  #4  0x00007f8594142fcd g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8afcd)
                                                  #5  0x00007f85941427cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
                                                  #6  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #7  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055883:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616516924e8 n/a (code + 0x20094e8)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055899:
                                                  #0  0x00007f8592d6477f __poll (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfa77f)
                                                  #1  0x000056165466e931 n/a (code + 0x4fe5931)
                                                  #2  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #3  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #4  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055900:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650de6 n/a (code + 0x4fc7de6)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x00005616546516fd n/a (code + 0x4fc86fd)
                                                  #8  0x00005616546515c4 n/a (code + 0x4fc85c4)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055882:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x00005616516a16d9 uv_cond_wait (code + 0x20186d9)
                                                  #3  0x00005616516924e8 n/a (code + 0x20094e8)
                                                  #4  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #5  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055890:
                                                  #0  0x00007f8592d6477f __poll (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfa77f)
                                                  #1  0x00007f85941160ce g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5e0ce)
                                                  #2  0x00007f85941161ec g_main_context_iteration (libglib-2.0.so.0 + 0x5e1ec)
                                                  #3  0x00007f85844898ad dconf_gdbus_worker_thread (libdconfsettings.so + 0xb8ad)
                                                  #4  0x00007f85941427cd g_thread_proxy (libglib-2.0.so.0 + 0x8a7cd)
                                                  #5  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #6  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055894:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x0000561654694726 n/a (code + 0x500b726)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650e39 n/a (code + 0x4fc7e39)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055898:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x00005616557e152d n/a (code + 0x615852d)
                                                  #4  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #5  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #6  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055901:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef1d8 pthread_cond_wait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x851d8)
                                                  #2  0x000056165466b49a n/a (code + 0x4fe249a)
                                                  #3  0x0000561654694726 n/a (code + 0x500b726)
                                                  #4  0x00005616546164d2 n/a (code + 0x4f8d4d2)
                                                  #5  0x00005616545d68a6 n/a (code + 0x4f4d8a6)
                                                  #6  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #7  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #8  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #9  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #10 0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #11 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #12 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055895:
                                                  #0  0x00007f8592cec9e6 __futex_abstimed_wait_common (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x829e6)
                                                  #1  0x00007f8592cef4bc pthread_cond_timedwait@@GLIBC_2.3.2 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x854bc)
                                                  #2  0x000056165466b5b0 n/a (code + 0x4fe25b0)
                                                  #3  0x0000561654694737 n/a (code + 0x500b737)
                                                  #4  0x000056165461663e n/a (code + 0x4f8d63e)
                                                  #5  0x0000561654650de6 n/a (code + 0x4fc7de6)
                                                  #6  0x0000561654651a48 n/a (code + 0x4fc8a48)
                                                  #7  0x000056165465169d n/a (code + 0x4fc869d)
                                                  #8  0x00005616546515b0 n/a (code + 0x4fc85b0)
                                                  #9  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #10 0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #11 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055892:
                                                  #0  0x00007f8592d71dc6 epoll_wait (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x107dc6)
                                                  #1  0x00005616547b66b4 n/a (code + 0x512d6b4)
                                                  #2  0x00005616547b43df n/a (code + 0x512b3df)
                                                  #3  0x000056165468ee89 n/a (code + 0x5005e89)
                                                  #4  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #5  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #6  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #7  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #8  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #9  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #10 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055949:
                                                  #0  0x00007f8592d66f2c __select (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xfcf2c)
                                                  #1  0x00007f84efee4697 _ZN15vscode_keyboard15ListenToXEventsEPv (keymapping.node + 0xd697)
                                                  #2  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #3  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055893:
                                                  #0  0x00007f8592d6074c read (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0xf674c)
                                                  #1  0x000056165183235e n/a (code + 0x21a935e)
                                                  #2  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #3  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #4  0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  
                                                  Stack trace of thread 1055940:
                                                  #0  0x00007f8592d71dc6 epoll_wait (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x107dc6)
                                                  #1  0x00005616547b66b4 n/a (code + 0x512d6b4)
                                                  #2  0x00005616547b43df n/a (code + 0x512b3df)
                                                  #3  0x000056165468ef47 n/a (code + 0x5005f47)
                                                  #4  0x000056165463834c n/a (code + 0x4faf34c)
                                                  #5  0x00005616545fa851 n/a (code + 0x4f71851)
                                                  #6  0x0000561654658d98 n/a (code + 0x4fcfd98)
                                                  #7  0x0000561654658f38 n/a (code + 0x4fcff38)
                                                  #8  0x000056165466bcf5 n/a (code + 0x4fe2cf5)
                                                  #9  0x00007f8592cefdd4 start_thread (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x85dd4)
                                                  #10 0x00007f8592d719b0 __clone3 (/nix/store/aw2fw9ag10wr9pf0qk4nk5sxi0q0bn56-glibc-2.37-8/lib/libc.so.6 + 0x1079b0)
                                                  ELF object binary architecture: AMD x86-64
```
### Notify maintainers

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.20230917.5d017a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
use vscode by home-manager
```
  programs.vscode = {
    enable = true;
    package = pkgs-unstable.vscode.fhs;
  }
`````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256327

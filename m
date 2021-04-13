From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.1 -> 21.0.2
Date: Tue, 13 Apr 2021 18:12:29 +0000
Message-ID: <118753.c818950977@nixpkgs.nixlore.dev>
In-Reply-To: <118753@nixpkgs.nixlore.dev>
References: <118753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118753#issuecomment-818950977
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial testing was fine and I can successfully launch applications and X11 but I just noticed that I cannot launch `sway` and `cage` anymore (Cage seems to fail due to XWayland segfaulting but for Sway I've disabled XWayland) - both of them will segfault but run fine if I revert this update (only the one commit, no other changes). This might only affect the `iris` driver though. I haven't seen any bug reports about this yet so it could also be Nixpkgs related. Not sure if I'll have time to investigate or if it's even worth it (vs. waiting for the next release).

Here's the output for starting Signal-Desktop via Cage:
```
sway[874]: glamor: No eglstream capable devices found
sway[874]: (EE)
sway[874]: (EE) Backtrace:
sway[874]: (EE) 0: Xwayland (OsSigHandler+0x25) [0x5a2925]
sway[874]: (EE) 1: /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libpthread.so.0 (funlockfile+0x50) [0x7f4f4f14e700]
sway[874]: (EE) 2: /run/opengl-driver/lib/dri/iris_dri.so (driCreateContextAttribs+0x56) [0x7f4f4d774386]
sway[874]: (EE) 3: /run/opengl-driver/lib/dri/iris_dri.so (driCreateNewContext+0x2e) [0x7f4f4d77482e]
sway[874]: (EE) 4: /nix/store/mijk8fqjp82xnh8w8b0s5jsxn10386qq-mesa-21.0.2-drivers/lib/libEGL_mesa.so.0 (dri2_setup_extensions+0x16) [0x7f4f4e8ce0c6]
sway[874]: (EE) 5: /nix/store/mijk8fqjp82xnh8w8b0s5jsxn10386qq-mesa-21.0.2-drivers/lib/libEGL_mesa.so.0 (dri2_initialize_drm+0x236) [0x7f4f4e8d3ca6]
sway[874]: (EE) 6: /nix/store/mijk8fqjp82xnh8w8b0s5jsxn10386qq-mesa-21.0.2-drivers/lib/libEGL_mesa.so.0 (dri2_initialize+0x88) [0x7f4f4e8cc258]
sway[874]: (EE) 7: /nix/store/mijk8fqjp82xnh8w8b0s5jsxn10386qq-mesa-21.0.2-drivers/lib/libEGL_mesa.so.0 (eglInitialize+0x1dc) [0x7f4f4e8c4b0c]
sway[874]: (EE) 8: Xwayland (xwl_glamor_gbm_init_egl+0xb9) [0x44c439]
sway[874]: (EE) 9: Xwayland (xwl_glamor_init+0x32) [0x44bc72]
sway[874]: (EE) 10: Xwayland (xwl_screen_init+0x6b9) [0x444799]
sway[874]: (EE) 11: Xwayland (AddScreen+0xd7) [0x56cef7]
sway[874]: (EE) 12: Xwayland (InitOutput+0xf5) [0x444965]
sway[874]: (EE) 13: Xwayland (dix_main+0x18c) [0x570aac]
sway[874]: (EE) 14: /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6 (__libc_start_main+0xed) [0x7f4f4efa1ded]
sway[874]: (EE) 15: Xwayland (_start+0x2a) [0x44239a]
sway[874]: (EE)
sway[874]: (EE) Segmentation fault at address 0xa0
sway[874]: (EE)
sway[874]: Fatal server error:
sway[874]: (EE) Caught signal 11 (Segmentation fault). Server aborting
sway[874]: (EE)
systemd-coredump[885]: Process 874 (Xwayland) of user 1001 dumped core.
sway[839]: 00:00:01.905 [ERROR] [xwayland/server.c:234] Xwayland startup failed, not setting up xwm
systemd-coredump[910]: Process 848 (signal-desktop) of user 1001 dumped core.
systemd-coredump[917]: Process 839 (.cage-wrapped) of user 1001 dumped core.
```

@vcunat do you mind if I just revert this commit for now or should we wait and see if we find a solution before this lands in `staging-next`/`master`?

From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Fri, 04 Aug 2023 17:30:20 +0000
Message-ID: <234839.c1665956559@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1665956559
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same segfault with mesa-23.1.3 + llvm-16.0.6:

```bash
#0  0x00000000ec5ebf02 _ZN4llvm17PMTopLevelManager16addImmutablePassEPNS_13ImmutablePassE (/nix/store/v73qn0qspzz4zxgig75nkrzmjm1d7xx5-llvm-16.0.6-lib/lib/libLLVM-16.so + 0xbebf02)
#1  0x00000000ec5edcce _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/v73qn0qspzz4zxgig75nkrzmjm1d7xx5-llvm-16.0.6-lib/lib/libLLVM-16.so + 0xbedcce)
#2  0x00000000ec5edd7a _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/v73qn0qspzz4zxgig75nkrzmjm1d7xx5-llvm-16.0.6-lib/lib/libLLVM-16.so + 0xbedd7a)
#3  0x00000000f577225d ac_create_passmgr (radeonsi_dri.so + 0x97225d)
#4  0x00000000f5773198 ac_init_llvm_compiler (radeonsi_dri.so + 0x973198)
#5  0x00000000f56830cb si_init_compiler (radeonsi_dri.so + 0x8830cb)
#6  0x00000000f56b8666 si_shader_select (radeonsi_dri.so + 0x8b8666)
#7  0x00000000f5b2b24a _Z17si_update_shadersIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEbP10si_context (radeonsi_dri.so + 0xd2b24a)
#8  0x00000000f5b32b24 _Z11si_draw_vboIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEvP12pipe_contextPK14pipe_draw_infojPK23pipe_draw_indirect_infoPK26pipe_draw_start_count_biasj (radeonsi_dri.so + 0xd32b24)
#9  0x00000000f5b29d89 _ZL17si_draw_rectangleP15blitter_contextPvPFS1_S0_Eiiiifj19blitter_attrib_typePK14blitter_attrib (radeonsi_dri.so + 0xd29d89)
#10 0x00000000f5aa50d7 util_blitter_clear_custom.constprop.0 (radeonsi_dri.so + 0xca50d7)
#11 0x00000000f56f1ed1 si_clear (radeonsi_dri.so + 0x8f1ed1)
#12 0x00000000f542def2 tc_call_clear (radeonsi_dri.so + 0x62def2)
#13 0x00000000f542ec9d tc_batch_execute (radeonsi_dri.so + 0x62ec9d)
#14 0x00000000f542f371 _tc_sync.constprop.0 (radeonsi_dri.so + 0x62f371)
#15 0x00000000f5435f88 tc_flush (radeonsi_dri.so + 0x635f88)
#16 0x00000000f4f0bc3b st_glFlush (radeonsi_dri.so + 0x10bc3b)
#17 0x00000000f5054550 _mesa_make_current (radeonsi_dri.so + 0x254550)
#18 0x00000000f4f249a6 st_api_make_current (radeonsi_dri.so + 0x1249a6)
#19 0x00000000f4e5bd83 dri_unbind_context (radeonsi_dri.so + 0x5bd83)
#20 0x00000000f4e5f642 driUnbindContext (radeonsi_dri.so + 0x5f642)
#21 0x00000000f71b434e dri2_make_current (libEGL_mesa.so.0 + 0x1c34e)
#22 0x00000000f71a4538 eglMakeCurrent (libEGL_mesa.so.0 + 0xc538)
#23 0x00000000f71eb7bc InternalLoseCurrent (/nix/store/bnbw5l7vyvmf0hw08p4vqcp0b34jgl7c-libglvnd-1.6.0/lib/libEGL.so.1.1.0 + 0x27bc)
#24 0x00000000f7ce8b25 SDL_EGL_MakeCurrent (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0xe8b25)
#25 0x00000000f7d360d7 Wayland_GLES_MakeCurrent (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x1360d7)
#26 0x00000000f7cfbe1b SDL_GL_MakeCurrent_REAL (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0xfbe1b)
#27 0x00000000f7cfc143 SDL_DestroyWindow_REAL.part.0 (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0xfc143)
#28 0x00000000f7cfc557 SDL_VideoQuit_REAL.part.0 (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0xfc557)
#29 0x00000000f7c1b066 SDL_QuitSubSystem_REAL (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x1b066)
#30 0x00000000f7c1b4c3 SDL_Quit_REAL (/nix/store/alw4c2ghk0wc1s87fyv93qxqyk4i7z5j-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x1b4c3)
#31 0x00000000f78383e6 __run_exit_handlers (/nix/store/bg2bd2v3bpajpspwn3il3iaj999yh6z3-glibc-2.37-8/lib/libc.so.6 + 0x383e6)
#32 0x00000000f78385f5 exit (/nix/store/bg2bd2v3bpajpspwn3il3iaj999yh6z3-glibc-2.37-8/lib/libc.so.6 + 0x385f5)
#33 0x00000000f781f7e5 __libc_start_call_main (/nix/store/bg2bd2v3bpajpspwn3il3iaj999yh6z3-glibc-2.37-8/lib/libc.so.6 + 0x1f7e5)
#34 0x00000000f781f89c __libc_start_main@@GLIBC_2.34 (/nix/store/bg2bd2v3bpajpspwn3il3iaj999yh6z3-glibc-2.37-8/lib/libc.so.6 + 0x1f89c)
#35 0x0000000008051a71 n/a (/home/bogdb/.local/share/Steam/ubuntu12_32/gldriverquery + 0x9a71)                                             ```

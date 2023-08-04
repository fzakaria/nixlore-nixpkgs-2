From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Fri, 04 Aug 2023 09:41:20 +0000
Message-ID: <234839.c1665328987@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1665328987
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on Sway/Wayland and can start Steam just fine. Some games (like Diablo IV) do work, while some others (Baldur's Gate 3) fail to start with the error "failed to collect displays". Whenever I start a game, I see this segfault:

```
Aug 04 11:30:38 jaghut systemd-coredump[20345]: [🡕] Process 20329 (gldriverquery) of user 1000 dumped core.
                                                
                                                Module /nix/store/2fpmbk0g0ggm9zq89af7phvvvv8dnm7n-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                                                Module /nix/store/1sqigjvgjxzgg93sb5sqm5xsbiyf52wx-libpciaccess-0.17/lib/libpciaccess.so.0.11.1 without build-id.
                                                Module /nix/store/9gyhjdryy7g26frwsxsbs0gdffjbaxr4-ncurses-6.4/lib/libncursesw.so.6.4 without build-id.
                                                Module /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib/libdrm_intel.so.1.0.0 without build-id.
                                                Module /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib/libdrm_nouveau.so.2.0.0 without build-id.
                                                Module /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib/libdrm_amdgpu.so.1.0.0 without build-id.
                                                Module /nix/store/zn8x1pr579kiwmkxkaxmxi8d7hmp486z-libelf-0.8.13/lib/libelf.so.0.8.13 without build-id.
                                                Module /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib/libdrm_radeon.so.1.0.1 without build-id.
                                                Module /nix/store/5p62fc7h9ij36fqsxlbq73mbwdhnmbkv-zlib-1.2.13/lib/libz.so.1.2.13 without build-id.
                                                Module /nix/store/m6kphh9rh424vbw5wq84jcg0r4is4sc5-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.
                                                Module /nix/store/bdvb8hqlzfvd2l7hihck3v42xz6vg1y9-libxshmfence-1.3.2/lib/libxshmfence.so.1.0.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-sync.so.1.0.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-present.so.0.0.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-dri3.so.0.1.0 without build-id.
                                                Module /nix/store/r8qkjii4zzdcc1rscgl85zgigswnh583-libdrm-2.4.115/lib/libdrm.so.2.4.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-xfixes.so.0.0.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-randr.so.0.1.0 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb-dri2.so.0.0.0 without build-id.
                                                Module /nix/store/k0r87f1hh9bxf6s2vkkkrrlwfkxsn1jx-expat-2.5.0/lib/libexpat.so.1.8.10 without build-id.
                                                Module /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libEGL.so.1.1.0 without build-id.
                                                Module /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libGLdispatch.so.0.0.0 without build-id.
                                                Module /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libGLX.so.0.0.0 without build-id.
                                                Module /nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libGL.so.1.7.0 without build-id.
                                                Module /nix/store/75chb8228pvmizwl1p3rjgm5kbwrmkd3-libxkbcommon-1.5.0/lib/libxkbcommon.so.0.0.0 without build-id.
                                                Module /nix/store/q2jypw35p276p27vi0ir3r7j969xnsd5-libgcrypt-1.10.2/lib/libgcrypt.so.20.4.2 without build-id.
                                                Module /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib/libX11-xcb.so.1.0.0 without build-id.
                                                Module /nix/store/3hgsdgr8ssc2i3a4wz5arzz2lcy80mdw-libgpg-error-1.47/lib/libgpg-error.so.0.34.0 without build-id.
                                                Module /nix/store/41d6dz6cj7kj52gfmbyqwhp4hkvbrmfg-systemd-253.6/lib/libsystemd.so.0.36.0 without build-id.
                                                Module /nix/store/d00zy8wpgbpi3d87b6r7n8zbcgs6maqh-xz-5.4.3/lib/liblzma.so.5.4.3 without build-id.
                                                Module /nix/store/8vhk2pvzi1d5v8bwh77bffflvpxb536d-dbus-1.14.8-lib/lib/libdbus-1.so.3.32.3 without build-id.
                                                Module /nix/store/v8q3s9i0inxslqis6bzz5v2davhq86b6-libxcb-1.15/lib/libxcb.so.1.1.0 without build-id.
                                                Module /nix/store/4q1rdnzq2dni789ciqi6s2bynds69789-libX11-1.8.6/lib/libX11.so.6.4.0 without build-id.
                                                Module /nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 without build-id.
                                                Module /nix/store/r94hyj3a2i5bb6j8i92bdszjiniz5q14-libcap-2.69-lib/lib/libcap.so.2.69 without build-id.
                                                Module /nix/store/pcpfgg9vvsgy14jg7lxwzrv8aglcf6a2-libXrender-0.9.11/lib/libXrender.so.1.3.0 without build-id.
                                                Module /nix/store/mwy5l9wmldfd9fwi3hxx2n8i7xgam40y-libXScrnSaver-1.2.4/lib/libXss.so.1.0.0 without build-id.
                                                Module /nix/store/zpjmlhhsyfhbygbs2pk4zc0yba1cq49h-libXrandr-1.5.3/lib/libXrandr.so.2.2.0 without build-id.
                                                Module /nix/store/dxz26l0h9k58gjlbjywsh3swdgs2pvn2-libXfixes-6.0.1/lib/libXfixes.so.3.1.0 without build-id.
                                                Module /nix/store/vv14klacqsfhcb7w286v3s8l86h9675b-libXi-1.8.1/lib/libXi.so.6.1.0 without build-id.
                                                Module /nix/store/k99gv1xmg2sqfbbv4vmwqaxb8r2vjwgv-libXcursor-1.2.1/lib/libXcursor.so.1.0.2 without build-id.
                                                Module /nix/store/9bbav4dab806x9jgyz5qv3gf17g9sska-libXext-1.3.5/lib/libXext.so.6.4.0 without build-id.
                                                Module libsensors.so.5 without build-id.
                                                Module libdecor-0.so.0 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module liblz4.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Stack trace of thread 20329:
                                                #0  0x00007f844e9817e2 _ZN4llvm17PMTopLevelManager16addImmutablePassEPNS_13ImmutablePassE (/nix/store/ssg8ncpa1spnipv7ypg7hsk0hlwq91r3-llvm-15.0.7-lib/lib/libLLVM-15.so + 0x11817e2)
                                                #1  0x00007f844e983318 _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/ssg8ncpa1spnipv7ypg7hsk0hlwq91r3-llvm-15.0.7-lib/lib/libLLVM-15.so + 0x1183318)
                                                #2  0x00007f844e9833c3 _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/ssg8ncpa1spnipv7ypg7hsk0hlwq91r3-llvm-15.0.7-lib/lib/libLLVM-15.so + 0x11833c3)
                                                #3  0x00007f8456156073 ac_create_passmgr (radeonsi_dri.so + 0x956073)
                                                #4  0x00007f8456156e80 ac_init_llvm_compiler (radeonsi_dri.so + 0x956e80)
                                                #5  0x00007f845607a167 si_init_compiler (radeonsi_dri.so + 0x87a167)
                                                #6  0x00007f84560ab469 si_shader_select (radeonsi_dri.so + 0x8ab469)
                                                #7  0x00007f84564c9845 _Z17si_update_shadersIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEbP10si_context (radeonsi_dri.so + 0xcc9845)
                                                #8  0x00007f84564d1559 _Z11si_draw_vboIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEvP12pipe_contextPK14pipe_draw_infojPK23pipe_draw_indirect_infoPK26pipe_draw_start_count_biasj (radeonsi_dri.so + 0xcd1559)
                                                #9  0x00007f84564c816f _ZL17si_draw_rectangleP15blitter_contextPvPFS1_S0_Eiiiifj19blitter_attrib_typePK14blitter_attrib (radeonsi_dri.so + 0xcc816f)
                                                #10 0x00007f84564491e4 util_blitter_clear_custom.constprop.0 (radeonsi_dri.so + 0xc491e4)
                                                #11 0x00007f84564493a6 util_blitter_clear (radeonsi_dri.so + 0xc493a6)
                                                #12 0x00007f84560e2497 si_clear (radeonsi_dri.so + 0x8e2497)
                                                #13 0x00007f8455e44d5f tc_call_clear (radeonsi_dri.so + 0x644d5f)
                                                #14 0x00007f8455e459a1 tc_batch_execute (radeonsi_dri.so + 0x6459a1)
                                                #15 0x00007f8455e46046 _tc_sync.constprop.0 (radeonsi_dri.so + 0x646046)
                                                #16 0x00007f8455e4ce4d tc_flush (radeonsi_dri.so + 0x64ce4d)
                                                #17 0x00007f845595ed80 st_glFlush (radeonsi_dri.so + 0x15ed80)
                                                #18 0x00007f8455a90488 _mesa_make_current (radeonsi_dri.so + 0x290488)
                                                #19 0x00007f8455975ec3 st_api_make_current (radeonsi_dri.so + 0x175ec3)
                                                #20 0x00007f84558b5d88 dri_unbind_context (radeonsi_dri.so + 0xb5d88)
                                                #21 0x00007f84558b957e driUnbindContext (radeonsi_dri.so + 0xb957e)
                                                #22 0x00007f8457a71b67 dri2_make_current (libEGL_mesa.so.0 + 0x1fb67)
                                                #23 0x00007f8457a62ce3 eglMakeCurrent (libEGL_mesa.so.0 + 0x10ce3)
                                                #24 0x00007f8457aa173c InternalLoseCurrent (/nix/store/1k87lf3ar245hg06kw4fynv4vmcj6pzc-libglvnd-1.6.0/lib/libEGL.so.1.1.0 + 0x373c)
                                                #25 0x00007f8458900e87 SDL_EGL_MakeCurrent (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x100e87)
                                                #26 0x00007f8458963fbc Wayland_GLES_MakeCurrent (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x163fbc)
                                                #27 0x00007f845891464a SDL_GL_MakeCurrent_REAL (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x11464a)
                                                #28 0x00007f8458914948 SDL_DestroyWindow_REAL.part.0 (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x114948)
                                                #29 0x00007f8458914d08 SDL_VideoQuit_REAL.part.0 (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x114d08)
                                                #30 0x00007f8458830f86 SDL_QuitSubSystem_REAL (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x30f86)
                                                #31 0x00007f8458831328 SDL_Quit_REAL (/nix/store/nbv6zqd8w6av5ng4c8qrcapcx87cvgjs-SDL2-2.28.1/lib/libSDL2-2.0.so.0.2800.1 + 0x31328)
                                                #32 0x00007f8458655255 __run_exit_handlers (/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6 + 0x3b255)
                                                #33 0x00007f845865538e exit (/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6 + 0x3b38e)
                                                #34 0x00007f845863dad5 __libc_start_call_main (/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6 + 0x23ad5)
                                                #35 0x00007f845863db89 __libc_start_main@@GLIBC_2.34 (/nix/store/1x4ijm9r1a88qk7zcmbbfza324gx1aac-glibc-2.37-8/lib/libc.so.6 + 0x23b89)
                                                #36 0x0000556ee660b5ba n/a (/home/bogdb/.local/share/Steam/ubuntu12_64/gldriverquery + 0xb5ba)
                                                ELF object binary architecture: AMD x86-64
                                               
```


I also get these errors from `pressure-vessel-wrap`:


```
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: W: Found more than one possible libdrm data directory from provider
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: /nix/store/3r6p0ws7kfwkakl72rww9104xqd2yb82-gvfs-1.50.5/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: Failed to load module: /nix/store/3r6p0ws7kfwkakl72rww9104xqd2yb82-gvfs-1.50.5/lib/gio/modules/libgvfsdbus.so
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: /nix/store/3r6p0ws7kfwkakl72rww9104xqd2yb82-gvfs-1.50.5/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: Failed to load module: /nix/store/3r6p0ws7kfwkakl72rww9104xqd2yb82-gvfs-1.50.5/lib/gio/modules/libgioremote-volume-monitor.so
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: /nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Aug 04 11:30:55 jaghut pressure-vessel-wrap[20969]: Failed to load module: /nix/store/hg0iba5aid4m3av3pqhj3xf93hza4d7g-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
```

Force-regenerating the font-cache, uninstalling the xdg desktop portals, upgrading the system, or rebooting, did not help.

System config:
- NixOS master with home-manager and flakes
- 5950X, 6900XT

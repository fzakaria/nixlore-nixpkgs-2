From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: gldriverquery segfaults
Date: Mon, 29 May 2023 18:18:44 +0000
Message-ID: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon Steam start, `gldriverquery` segfaults.

I'm not sure what it does exactly, but from the name i guess it queries the driver version. :)

With this crashing, it would make sense why a lot of games bring up a pop-up saying "Your graphics driver is out of date"
before launching the game, which is somewhat annoying.

Logs:
```
May 29 20:02:29 X570AM systemd-coredump[97164]: [🡕] Process 97147 (gldriverquery) of user 1000 dumped core.

                                                Module /nix/store/yazs3bdl481s2kyffgsa825ihy1adn8f-gcc-12.2.0-lib/lib/libstdc++.so.6.0.30 without build-id.
                                                Module /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib/libdrm_nouveau.so.2.0.0 without build-id.
                                                Module /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib/libdrm_amdgpu.so.1.0.0 without build-id.
                                                Module /nix/store/iwihad8z8kszy0yhz0qldcnd9hx4k41f-libelf-0.8.13/lib/libelf.so.0.8.13 without build-id.
                                                Module /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib/libdrm_radeon.so.1.0.1 without build-id.
                                                Module /nix/store/hr3m53r0nhyqx80sg0bz9xjgk6jg009k-zlib-1.2.13/lib/libz.so.1.2.13 without build-id.
                                                Module /nix/store/5gk8zqasr9hdhm9nhl0y7g0g7bf5lvbc-gcc-12.2.0-libgcc/lib/libgcc_s.so.1 without build-id.
                                                Module /nix/store/1sbyv1g55920190897a5c7ns326dr6jl-libxshmfence-1.3/lib/libxshmfence.so.1.0.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-sync.so.1.0.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-present.so.0.0.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-dri3.so.0.0.0 without build-id.
                                                Module /nix/store/f9bx50s498ssdy627kdm090qw0ah8xfv-libdrm-2.4.115/lib/libdrm.so.2.4.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-xfixes.so.0.0.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-randr.so.0.1.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb-dri2.so.0.0.0 without build-id.
                                                Module /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib/libX11-xcb.so.1.0.0 without build-id.
                                                Module /nix/store/r8dlmcy5a93qxdgsvsywbg3s51fwyvwi-expat-2.5.0/lib/libexpat.so.1.8.10 without build-id.
                                                Module /nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib/libEGL.so.1.1.0 without build-id.
                                                Module /nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib/libGLdispatch.so.0.0.0 without build-id.
                                                Module /nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib/libGLX.so.0.0.0 without build-id.
                                                Module /nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib/libGL.so.1.7.0 without build-id.
                                                Module /nix/store/p82p6zkizrd4h798hr8k3wlnnnfczfxb-libxkbcommon-1.5.0/lib/libxkbcommon.so.0.0.0 without build-id.
                                                Module /nix/store/hlazjna99gpav0skpmclab9z5ywkxwx7-libgcrypt-1.10.2/lib/libgcrypt.so.20.4.2 without build-id.
                                                Module /nix/store/mgqqvnpvh8b9zm7ccilxwharnbmbc1xa-libgpg-error-1.47/lib/libgpg-error.so.0.34.0 without build-id.
                                                Module /nix/store/1cyi24kkmqr18h3k5s709mwsxcr5ipnp-xz-5.4.3/lib/liblzma.so.5.4.3 without build-id.
                                                Module /nix/store/75wxj2a3c0pdbf46bzmff8qr9vbjm5y1-systemd-253.3/lib/libsystemd.so.0.36.0 without build-id.
                                                Module /nix/store/4v792zhb70ljg6ssi5hsw97zwxbimm79-dbus-1.14.6-lib/lib/libdbus-1.so.3.32.2 without build-id.
                                                Module /nix/store/3k3yq754q7lhm07msk0775fq7aqmmp06-libcap-2.68-lib/lib/libcap.so.2.68 without build-id.
                                                Module /nix/store/n4f65a9nc753mysa4jqszbdqwf83xggz-libXrender-0.9.10/lib/libXrender.so.1.3.0 without build-id.
                                                Module /nix/store/my33lcccyvr4hskbzq4ci44j7y8aydy7-libxcb-1.14/lib/libxcb.so.1.1.0 without build-id.
                                                Module /nix/store/37y0nbz5xhd52hq00xcqf28l98z34z25-libXScrnSaver-1.2.3/lib/libXss.so.1.0.0 without build-id.
                                                Module /nix/store/3jnr005w1j8sdslj0dxvyysqdyp6ly9k-libXrandr-1.5.2/lib/libXrandr.so.2.2.0 without build-id.
                                                Module /nix/store/b8zjcab4xsjpqlh9fwhz3f96257cdrgc-libXfixes-6.0.0/lib/libXfixes.so.3.1.0 without build-id.
                                                Module /nix/store/y2hn0i1yj5haw00k94gg94x2b95f7ip3-libXi-1.8/lib/libXi.so.6.1.0 without build-id.
                                                Module /nix/store/h13db26bchiqcf1z99g6s0lja1cb0l9y-libXcursor-1.2.0/lib/libXcursor.so.1.0.2 without build-id.
                                                Module /nix/store/izx2582d313nw8fzsb2wxqdbj432fxhj-libXext-1.3.4/lib/libXext.so.6.4.0 without build-id.
                                                Module /nix/store/gaw40jg1m4q62dsmfvwdahvbs7grl40g-libX11-1.8.4/lib/libX11.so.6.4.0 without build-id.
                                                Module /nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2.0.so.0.2600.5 without build-id.
                                                Module libncursesw.so.6 without build-id.
                                                Module libdecor-0.so.0 without build-id.
                                                Module libffi.so.8 without build-id.
                                                Module liblz4.so.1 without build-id.
                                                Module libzstd.so.1 without build-id.
                                                Stack trace of thread 97147:
                                                #0  0x00007fa84849d252 _ZN4llvm17PMTopLevelManager16addImmutablePassEPNS_13ImmutablePassE (/nix/store/98sq0hkrbda37k9i>
                                                #1  0x00007fa84849ed88 _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/98sq0hkrbda37k9iayqdqchkibp853>
                                                #2  0x00007fa84849ee33 _ZN4llvm17PMTopLevelManager12schedulePassEPNS_4PassE (/nix/store/98sq0hkrbda37k9iayqdqchkibp853>
                                                #3  0x00007fa84fb707f5 ac_init_llvm_compiler (radeonsi_dri.so + 0x93f7f5)
                                                #4  0x00007fa84faa1d3f si_init_compiler (radeonsi_dri.so + 0x870d3f)
                                                #5  0x00007fa84fad504d si_shader_select (radeonsi_dri.so + 0x8a404d)
                                                #6  0x00007fa84feaa045 _Z17si_update_shadersIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEbP10si_co>
                                                #7  0x00007fa84feb1f89 _Z11si_draw_vboIL13amd_gfx_level13EL11si_has_tess0EL9si_has_gs0EL10si_has_ngg1EEvP12pipe_contex>
                                                #8  0x00007fa84fea892f _ZL17si_draw_rectangleP15blitter_contextPvPFS1_S0_Eiiiifj19blitter_attrib_typePK14blitter_attri>
                                                #9  0x00007fa84fe28f54 util_blitter_clear_custom.constprop.0 (radeonsi_dri.so + 0xbf7f54)
                                                #10 0x00007fa84fe29116 util_blitter_clear (radeonsi_dri.so + 0xbf8116)
                                                #11 0x00007fa84fb0bd47 si_clear (radeonsi_dri.so + 0x8dad47)
                                                #12 0x00007fa84f86e62f tc_call_clear (radeonsi_dri.so + 0x63d62f)
                                                #13 0x00007fa84f86e82a tc_batch_execute (radeonsi_dri.so + 0x63d82a)
                                                #14 0x00007fa84f86f8c6 _tc_sync.constprop.0 (radeonsi_dri.so + 0x63e8c6)
                                                #15 0x00007fa84f8767f8 tc_flush (radeonsi_dri.so + 0x6457f8)
                                                #16 0x00007fa84f38ce00 st_glFlush (radeonsi_dri.so + 0x15be00)
                                                #17 0x00007fa84f4bc238 _mesa_make_current (radeonsi_dri.so + 0x28b238)
                                                #18 0x00007fa84f3a39d3 st_api_make_current (radeonsi_dri.so + 0x1729d3)
                                                #19 0x00007fa84f2e3ad8 dri_unbind_context (radeonsi_dri.so + 0xb2ad8)
                                                #20 0x00007fa84f2e712e driUnbindContext (radeonsi_dri.so + 0xb612e)
                                                #21 0x00007fa8511d1a37 dri2_make_current (libEGL_mesa.so.0 + 0x1fa37)
                                                #22 0x00007fa8511c2ca3 eglMakeCurrent (libEGL_mesa.so.0 + 0x10ca3)
                                                #23 0x00007fa85120071c InternalLoseCurrent (/nix/store/h20rb25nyc4jgcjnrs00mql7bx6glhlc-libglvnd-1.6.0/lib/libEGL.so.1>
                                                #24 0x00007fa8521bf8a7 SDL_EGL_MakeCurrent (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2.0.so>
                                                #25 0x00007fa852221efc Wayland_GLES_MakeCurrent (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2>
                                                #26 0x00007fa8521d2eda SDL_GL_MakeCurrent_REAL (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2.>
                                                #27 0x00007fa8521d32ed SDL_DestroyWindow_REAL.part.0 (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libS>
                                                #28 0x00007fa8521d3538 SDL_VideoQuit_REAL.part.0 (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2->
                                                #29 0x00007fa8520e9f96 SDL_QuitSubSystem_REAL (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2.0>
                                                #30 0x00007fa8520ea338 SDL_Quit_REAL (/nix/store/prlj29zdiqlbsip0j85lwnnqm7syaz4k-SDL2-2.26.5/lib/libSDL2-2.0.so.0.260>
                                                #31 0x00007fa851f0e285 __run_exit_handlers (/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so.6 + 0>
                                                #32 0x00007fa851f0e3be exit (/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so.6 + 0x3b3be)
                                                #33 0x00007fa851ef6ad5 __libc_start_call_main (/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/libc.so.6 >
                                                #34 0x00007fa851ef6b89 __libc_start_main@@GLIBC_2.34 (/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/lib>
                                                #35 0x000055b7b7c0b5ba n/a (/home/ricardo/.local/share/Steam/ubuntu12_64/gldriverquery + 0xb5ba)
                                                ELF object binary architecture: AMD x86-64
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Steam
2. Check `journalctl -b` and scroll to the bottom

### Expected behavior
I'd expect `gldriverquery` to not segfault upon Steam launch.

### Additional context
Related: https://github.com/ValveSoftware/steam-for-linux/issues/8853

It looks like it could be an issue with LLVM 15. Perhaps building Mesa with LLVM 16 could solve this.

### Notify maintainers

@jagajaga @jonringer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.16, NixOS, 23.11 (Tapir), 23.11.20230524.f91ee30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/38rzi6kzh5ilbpdgpvd8aj34vksgkcfa-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234839

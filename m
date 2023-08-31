From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Thu, 31 Aug 2023 06:11:31 +0000
Message-ID: <247766.c1700423235@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1700423235
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, next time I should probably test things like nixosTests.xterm first, looks like X crashes:
```
subtest: Test if we can see username in slick-greeter
machine: waiting for Alice Foobar to appear on screen
machine # [    9.932209] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    9.934166] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    9.940142] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    9.941693] systemd[1]: Stopping User and Group Name Lookups...
machine # [   10.009282] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [   10.015620] systemd[1]: nscd.service: Deactivated successfully.
machine # [   10.030846] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [   10.038861] nsncd[917]: Aug 31 06:08:51.964 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [   10.049507] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [   10.054351] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [   10.187610] systemd[1]: Reached target Host and Network Name Lookups.
machine # [   10.190295] systemd[1]: Reached target User and Group Name Lookups.
machine # [   10.193311] systemd[1]: Finished Network Manager Wait Online.
machine # [   10.195303] systemd[1]: Reached target Network is Online.
machine # [   10.198319] systemd[1]: Reached target Multi-User System.
machine # [   10.200324] systemd[1]: Reached target Graphical Interface.
machine # [   10.415813] SVM: TSC scaling supported
machine # [   10.417514] kvm: Nested Virtualization enabled
machine # [   10.418510] SVM: kvm: Nested Paging enabled
machine # [   10.420477] SVM: Virtual VMLOAD VMSAVE supported
machine # [   10.421434] SVM: Virtual GIF supported
machine # [   10.422517] SVM: LBR virtualization supported
machine # [   10.369900] systemd[1]: Startup finished in 4.352s (kernel) + 6.017s (userspace) = 10.369s.
machine # [   10.466605] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [   10.743843] EDAC MC: Ver: 3.0.0
machine # [   11.040393] (udev-worker)[525]: vtcon0: Process '/nix/store/sabybrrms75zv55a3nx2qsfyp9h5jbr3-systemd-253.6/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
machine # [   11.267132] systemd[1]: Created slice Slice /system/systemd-coredump.
machine # [   11.283371] systemd[1]: Started Process Core Dump (PID 955/UID 0).
machine # [   11.793212] systemd-coredump[957]: Process 934 (X) of user 0 dumped core.
machine # 
machine # Module libffi.so.8 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libglamoregl.so without build-id.
machine # Module modesetting_drv.so without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libglx.so without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libfontenc.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libXfont2.so.2 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libxcvt.so.0 without build-id.
machine # Module libunwind.so.8 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module Xorg without build-id.
machine # Stack trace of thread 934:
machine # #0  0x00007f06ed683a8c __pthread_kill_implementation (libc.so.6 + 0x87a8c)
machine # #1  0x00007f06ed634c86 raise (libc.so.6 + 0x38c86)
machine # #2  0x00007f06ed61e8ba abort (libc.so.6 + 0x228ba)
machine # #3  0x00000000005b8eba OsAbort (Xorg + 0x1b8eba)
machine # #4  0x00000000005be4d3 AbortServer (Xorg + 0x1be4d3)
machine # #5  0x00000000005bf445 FatalError (Xorg + 0x1bf445)
machine # #6  0x00000000005b63f8 OsSigHandler (Xorg + 0x1b63f8)
machine # #7  0x00007f06ed634d30 __restore_rt (libc.so.6 + 0x38d30)
machine # #8  0x00007f06ee01c44c _dl_relocate_object (ld-linux-x86-64.so.2 + 0xe44c)
machine # #9  0x00007f06ee01a1b2 dl_open_worker_begin (ld-linux-x86-64.so.2 + 0xc1b2)
machine # #10 0x00007f06ee00f4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #11 0x00007f06ee01975a dl_open_worker (ld-linux-x86-64.so.2 + 0xb75a)
machine # #12 0x00007f06ee00f4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #13 0x00007f06ee019b4c _dl_open (ld-linux-x86-64.so.2 + 0xbb4c)
machine # #14 0x00007f06ed67df0c dlopen_doit (libc.so.6 + 0x81f0c)
machine # #15 0x00007f06ee00f4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #16 0x00007f06ee00f603 _dl_catch_error (ld-linux-x86-64.so.2 + 0x1603)
machine # #17 0x00007f06ed67d9df _dlerror_run (libc.so.6 + 0x819df)
machine # #18 0x00007f06ed67dfc1 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x81fc1)
machine # #19 0x00007f06ecd6f48e loader_open_driver_lib (libgbm.so.1 + 0x648e)
machine # #20 0x00007f06ecd6f629 loader_open_driver (libgbm.so.1 + 0x6629)
machine # #21 0x00007f06ecd6dce7 dri_screen_create_for_driver (libgbm.so.1 + 0x4ce7)
machine # #22 0x00007f06ecd6dec0 dri_screen_create_sw (libgbm.so.1 + 0x4ec0)
machine # #23 0x00007f06ecd6e0ab dri_device_create (libgbm.so.1 + 0x50ab)
machine # #24 0x00007f06ecd6c77c find_backend (libgbm.so.1 + 0x377c)
machine # #25 0x00007f06ecd6c8b4 gbm_create_device (libgbm.so.1 + 0x38b4)
machine # #26 0x00007f06ecd834c1 glamor_egl_init (libglamoregl.so + 0x94c1)
machine # #27 0x00007f06ecdbd7b3 PreInit (modesetting_drv.so + 0xc7b3)
machine # #28 0x0000000000488b93 InitOutput (Xorg + 0x88b93)
machine # #29 0x00000000004494c0 dix_main (Xorg + 0x494c0)
machine # #30 0x00007f06ed61face __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #31 0x00007f06ed61fb89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #32 0x0000000000432795 _start (Xorg + 0x32795)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   11.876638] systemd[1]: systemd-coredump@0-955-0.service: Deactivated successfully.
machine # [   11.878376] systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
machine # [   11.880207] systemd[1]: display-manager.service: Failed with result 'exit-code'.
machine # [   12.289697] systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 1.
machine # [   12.293573] systemd[1]: Stopped Display Manager.
machine # [   12.294916] systemd[1]: Starting Display Manager...
machine # [   12.359090] systemd[1]: Started Display Manager.
machine # [   12.686448] systemd[1]: Started Process Core Dump (PID 991/UID 0).
machine # [   12.858289] systemd-coredump[992]: Process 975 (X) of user 0 dumped core.
machine # 
machine # Module libffi.so.8 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libglamoregl.so without build-id.
machine # Module modesetting_drv.so without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libglx.so without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libfontenc.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libXfont2.so.2 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libxcvt.so.0 without build-id.
machine # Module libunwind.so.8 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module Xorg without build-id.
machine # Stack trace of thread 975:
machine # #0  0x00007f48d626ea8c __pthread_kill_implementation (libc.so.6 + 0x87a8c)
machine # #1  0x00007f48d621fc86 raise (libc.so.6 + 0x38c86)
machine # #2  0x00007f48d62098ba abort (libc.so.6 + 0x228ba)
machine # #3  0x00000000005b8eba OsAbort (Xorg + 0x1b8eba)
machine # #4  0x00000000005be4d3 AbortServer (Xorg + 0x1be4d3)
machine # #5  0x00000000005bf445 FatalError (Xorg + 0x1bf445)
machine # #6  0x00000000005b63f8 OsSigHandler (Xorg + 0x1b63f8)
machine # #7  0x00007f48d621fd30 __restore_rt (libc.so.6 + 0x38d30)
machine # #8  0x00007f48d6c0744c _dl_relocate_object (ld-linux-x86-64.so.2 + 0xe44c)
machine # #9  0x00007f48d6c051b2 dl_open_worker_begin (ld-linux-x86-64.so.2 + 0xc1b2)
machine # #10 0x00007f48d6bfa4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #11 0x00007f48d6c0475a dl_open_worker (ld-linux-x86-64.so.2 + 0xb75a)
machine # #12 0x00007f48d6bfa4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #13 0x00007f48d6c04b4c _dl_open (ld-linux-x86-64.so.2 + 0xbb4c)
machine # #14 0x00007f48d6268f0c dlopen_doit (libc.so.6 + 0x81f0c)
machine # #15 0x00007f48d6bfa4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #16 0x00007f48d6bfa603 _dl_catch_error (ld-linux-x86-64.so.2 + 0x1603)
machine # #17 0x00007f48d62689df _dlerror_run (libc.so.6 + 0x819df)
machine # #18 0x00007f48d6268fc1 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x81fc1)
machine # #19 0x00007f48d595a48e loader_open_driver_lib (libgbm.so.1 + 0x648e)
machine # #20 0x00007f48d595a629 loader_open_driver (libgbm.so.1 + 0x6629)
machine # #21 0x00007f48d5958ce7 dri_screen_create_for_driver (libgbm.so.1 + 0x4ce7)
machine # #22 0x00007f48d5958ec0 dri_screen_create_sw (libgbm.so.1 + 0x4ec0)
machine # #23 0x00007f48d59590ab dri_device_create (libgbm.so.1 + 0x50ab)
machine # #24 0x00007f48d595777c find_backend (libgbm.so.1 + 0x377c)
machine # #25 0x00007f48d59578b4 gbm_create_device (libgbm.so.1 + 0x38b4)
machine # #26 0x00007f48d596e4c1 glamor_egl_init (libglamoregl.so + 0x94c1)
machine # #27 0x00007f48d59a87b3 PreInit (modesetting_drv.so + 0xc7b3)
machine # #28 0x0000000000488b93 InitOutput (Xorg + 0x88b93)
machine # #29 0x00000000004494c0 dix_main (Xorg + 0x494c0)
machine # #30 0x00007f48d620aace __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #31 0x00007f48d620ab89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #32 0x0000000000432795 _start (Xorg + 0x32795)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   12.944089] systemd[1]: systemd-coredump@1-991-0.service: Deactivated successfully.
machine # [   12.945647] systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
machine # [   12.947496] systemd[1]: display-manager.service: Failed with result 'exit-code'.
machine # [   13.355628] systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 2.
machine # [   13.362348] systemd[1]: Stopped Display Manager.
machine # [   13.364720] systemd[1]: Starting Display Manager...
machine # [   13.423262] systemd[1]: Started Display Manager.
machine # [   13.732544] systemd[1]: Started Process Core Dump (PID 1023/UID 0).
machine # [   13.898185] systemd-coredump[1024]: Process 1007 (X) of user 0 dumped core.
machine # 
machine # Module libffi.so.8 without build-id.
machine # Module libxcb-randr.so.0 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libglamoregl.so without build-id.
machine # Module modesetting_drv.so without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libglx.so without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libfontenc.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libXfont2.so.2 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libpciaccess.so.0 without build-id.
machine # Module libxcvt.so.0 without build-id.
machine # Module libunwind.so.8 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module Xorg without build-id.
machine # Stack trace of thread 1007:
machine # #0  0x00007ff736a5ea8c __pthread_kill_implementation (libc.so.6 + 0x87a8c)
machine # #1  0x00007ff736a0fc86 raise (libc.so.6 + 0x38c86)
machine # #2  0x00007ff7369f98ba abort (libc.so.6 + 0x228ba)
machine # #3  0x00000000005b8eba OsAbort (Xorg + 0x1b8eba)
machine # #4  0x00000000005be4d3 AbortServer (Xorg + 0x1be4d3)
machine # #5  0x00000000005bf445 FatalError (Xorg + 0x1bf445)
machine # #6  0x00000000005b63f8 OsSigHandler (Xorg + 0x1b63f8)
machine # #7  0x00007ff736a0fd30 __restore_rt (libc.so.6 + 0x38d30)
machine # #8  0x00007ff7373f744c _dl_relocate_object (ld-linux-x86-64.so.2 + 0xe44c)
machine # #9  0x00007ff7373f51b2 dl_open_worker_begin (ld-linux-x86-64.so.2 + 0xc1b2)
machine # #10 0x00007ff7373ea4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #11 0x00007ff7373f475a dl_open_worker (ld-linux-x86-64.so.2 + 0xb75a)
machine # #12 0x00007ff7373ea4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #13 0x00007ff7373f4b4c _dl_open (ld-linux-x86-64.so.2 + 0xbb4c)
machine # #14 0x00007ff736a58f0c dlopen_doit (libc.so.6 + 0x81f0c)
machine # #15 0x00007ff7373ea4e1 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x14e1)
machine # #16 0x00007ff7373ea603 _dl_catch_error (ld-linux-x86-64.so.2 + 0x1603)
machine # #17 0x00007ff736a589df _dlerror_run (libc.so.6 + 0x819df)
machine # #18 0x00007ff736a58fc1 dlopen@GLIBC_2.2.5 (libc.so.6 + 0x81fc1)
machine # #19 0x00007ff73614a48e loader_open_driver_lib (libgbm.so.1 + 0x648e)
machine # #20 0x00007ff73614a629 loader_open_driver (libgbm.so.1 + 0x6629)
machine # #21 0x00007ff736148ce7 dri_screen_create_for_driver (libgbm.so.1 + 0x4ce7)
machine # #22 0x00007ff736148ec0 dri_screen_create_sw (libgbm.so.1 + 0x4ec0)
machine # #23 0x00007ff7361490ab dri_device_create (libgbm.so.1 + 0x50ab)
machine # #24 0x00007ff73614777c find_backend (libgbm.so.1 + 0x377c)
machine # #25 0x00007ff7361478b4 gbm_create_device (libgbm.so.1 + 0x38b4)
machine # #26 0x00007ff73615e4c1 glamor_egl_init (libglamoregl.so + 0x94c1)
machine # #27 0x00007ff7361987b3 PreInit (modesetting_drv.so + 0xc7b3)
machine # #28 0x0000000000488b93 InitOutput (Xorg + 0x88b93)
machine # #29 0x00000000004494c0 dix_main (Xorg + 0x494c0)
machine # #30 0x00007ff7369faace __libc_start_call_main (libc.so.6 + 0x23ace)
machine # #31 0x00007ff7369fab89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
machine # #32 0x0000000000432795 _start (Xorg + 0x32795)
machine # ELF object binary architecture: AMD x86-64
machine # 
machine # [   13.989362] systemd[1]: systemd-coredump@2-1023-0.service: Deactivated successfully.
machine # [   13.991173] systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
machine # [   13.993246] systemd[1]: display-manager.service: Failed with result 'exit-code'.
machine # [   14.392566] systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
machine # [   14.394678] systemd[1]: Stopped Display Manager.
machine # [   14.397676] systemd[1]: display-manager.service: Start request repeated too quickly.
machine # [   14.399528] systemd[1]: display-manager.service: Failed with result 'exit-code'.
machine # [   14.401283] systemd[1]: Failed to start Display Manager.
machine # [   14.402684] systemd[1]: display-manager.service: Triggering OnFailure= dependencies.
machine # [   14.404517] systemd[1]: display-manager.service: Failed to enqueue OnFailure= job, ignoring: Unit plymouth-quit.service not found.
```
Edit: Likely caused by cairo update as I can reproduce on nixos-unstable with only applying cairo upd, I am confused

---

bt full obtained using https://blog.thalheim.io/2023/01/08/how-to-execute-nixos-tests-interactively-for-debugging/, sounds like it wants to dlopen `/run/opengl-driver/lib/dri/zink_dri.so` but complains `error: Cannot access memory at address 0x1a` :confused:
```gdb
#0  __pthread_kill_implementation (threadid=<optimized out>, 
    signo=signo@entry=6, no_tid=no_tid@entry=0) at pthread_kill.c:44
        tid = <optimized out>
        ret = 0
        pd = <optimized out>
        old_mask = {__val = {7}}
        ret = <optimized out>
#1  0x00007fe698ba8af3 in __pthread_kill_internal (signo=6, 
    threadid=<optimized out>) at pthread_kill.c:78
No locals.
#2  0x00007fe698b59c86 in __GI_raise (sig=sig@entry=6)
    at ../sysdeps/posix/raise.c:26
        ret = <optimized out>
#3  0x00007fe698b438ba in __GI_abort () at abort.c:79
        save_stage = 1
        act = {__sigaction_handler = {sa_handler = 0x20, 
            sa_sigaction = 0x20}, sa_mask = {__val = {0, 0, 0, 0, 0, 
              3274791438451569453, 7795511251046379826, 3415824665467118185, 
              3419188058604728173, 2, 9223372036854775814, 0, 0, 0, 0, 0}}, 
          sa_flags = 67108868, sa_restorer = 0x7fe698b59d30 <__restore_rt>}
#4  0x00000000005b8eba in OsAbort ()
No symbol table info available.
#5  0x00000000005be4d3 in AbortServer ()
No symbol table info available.
#6  0x00000000005bf445 in FatalError ()
No symbol table info available.
#7  0x00000000005b63f8 in OsSigHandler ()
No symbol table info available.
#8  <signal handler called>
No locals.
#9  elf_dynamic_do_Rela (skip_ifunc=0, lazy=0, nrelative=0, relsize=0, 
    reladdr=0, scope=0xbce718, map=0xbce390)
    at ../sysdeps/generic/ldsodefs.h:80
        relative = 0x0
        end = 0x0
        l_addr = 140628337364992
        symtab = <optimized out>
        r2 = <optimized out>
        r = 0x0
        end2 = <optimized out>
        relative = <optimized out>
        r = <optimized out>
        end = <optimized out>
        l_addr = <optimized out>
        symtab = <optimized out>
        r2 = <optimized out>
        end2 = <optimized out>
        version = <optimized out>
        ndx = <optimized out>
        sym = <optimized out>
        r_addr_arg = <optimized out>
        rversion = <optimized out>
        sym_map = <optimized out>
        ndx = <optimized out>
        sym = <optimized out>
        r_addr_arg = <optimized out>
        sym_map = <optimized out>
#10 _dl_relocate_object (l=0xbce390, scope=<optimized out>, 
    reloc_mode=reloc_mode@entry=0, consider_profiling=<optimized out>, 
    consider_profiling@entry=0) at dl-reloc.c:301
        ranges_index = 0
        ranges = {{start = 0, size = 0, nrelative = 0, lazy = 0}, {start = 0, 
            size = 0, nrelative = 0, lazy = 0}}
        edr_lazy = <optimized out>
        textrels = <optimized out>
        errstring = 0x0
        lazy = <optimized out>
        skip_ifunc = 0
        consider_symbind = <optimized out>
#11 0x00007fe69953f1b2 in dl_open_worker_begin (a=a@entry=0x7fff2cfa5180)
    at dl-open.c:702
        i = <optimized out>
        args = 0x7fff2cfa5180
        file = <optimized out>
        mode = -2147483390
        call_map = <optimized out>
        dst = <optimized out>
        new = 0xbce390
        __PRETTY_FUNCTION__ = "dl_open_worker_begin"
        r = <optimized out>
        reloc_mode = 0
        first = <optimized out>
        last = <optimized out>
        j = <optimized out>
        l = <optimized out>
        relocation_in_progress = <optimized out>
        any_tls = <optimized out>
#12 0x00007fe6995344e1 in __GI__dl_catch_exception (
    exception=exception@entry=0x7fff2cfa4fe0, 
    operate=operate@entry=0x7fe69953ef00 <dl_open_worker_begin>, 
    args=args@entry=0x7fff2cfa5180) at dl-catch.c:237
        errcode = 2
        c = {exception = 0x7fff2cfa4fe0, errcode = 0x7fff2cfa4eec, env = {{
              __jmpbuf = {140733947990400, -8205280483681154369, 
                140628391783000, 140733947989984, 140628372046990, 
                140628391782920, -8205280483498702145, -8209051060723037505}, 
              __mask_was_saved = -1430435137, __saved_mask = {__val = {
                  10237693012986514111, 7089075267568427382, 0, 0, 0, 
                  12373760, 12390410, 12229840, 140628370512080, 
                  13589026101909735283, 12402724, 12229920, 140628370659552, 
                  12402724, 140733947989976, 12229944}}}}}
        old = 0x7fff2cfa5060
#13 0x00007fe69953e75a in dl_open_worker (a=a@entry=0x7fff2cfa5180)
    at dl-open.c:782
        ex = {
          objname = 0xbce08f "pk45dyapjxvwjn3rxfmqsvln73-xorg-server-21.1.8/bin/Xorg", errstring = 0xbce070 "\016\021\275", 
          message_buffer = 0xbce070 "\016\021\275"}
        err = <optimized out>
        args = 0x7fff2cfa5180
        mode = <optimized out>
        new = <optimized out>
#14 0x00007fe6995344e1 in __GI__dl_catch_exception (
    exception=exception@entry=0x7fff2cfa5160, 
    operate=operate@entry=0x7fe69953e720 <dl_open_worker>, 
    args=args@entry=0x7fff2cfa5180) at dl-catch.c:237
        errcode = 2
        c = {exception = 0x7fff2cfa5160, errcode = 0x7fff2cfa505c, env = {{
              __jmpbuf = {140733947990368, -8205280483681154369, 
                140733947996392, 23, 140628372046990, 140628391782920, 
                -8205280483819566401, -8209051060723037505}, 
              __mask_was_saved = -1751299393, __saved_mask = {__val = {
                  10237693012986514111, 140733947990496, 0, 12229760, 0, 30, 
                  12402783, 12384224, 140733947990288, 12402783, 
                  140733947990304, 140733947990608, 140628381222202, 
                  140628370653251, 140628381221706, 4707197592648237900}}}}}
        old = 0x7fff2cfa5260
#15 0x00007fe69953eb4c in _dl_open (
    file=0x7fff2cfa5450 "/run/opengl-driver/lib/dri/zink_dri.so", 
    mode=<optimized out>, 
    caller_dlopen=0x7fe69829448e <loader_open_driver_lib+190>, 
    nsid=<optimized out>, argc=23, argv=0x7fff2cfa68e8, env=0x7fff2cfa69a8)
    at dl-open.c:884
        args = {
          file = 0x7fff2cfa5450 "/run/opengl-driver/lib/dri/zink_dri.so", 
          mode = -2147483390, 
          caller_dlopen = 0x7fe69829448e <loader_open_driver_lib+190>, 
          map = 0xbce390, nsid = 0, original_global_scope_pending_adds = 0, 
          libc_already_loaded = true, worker_continue = false, argc = 23, 
          argv = 0x7fff2cfa68e8, env = 0x7fff2cfa69a8}
        exception = {
          objname = 0xbce08f "pk45dyapjxvwjn3rxfmqsvln73-xorg-server-21.1.8/bin/Xorg", errstring = 0xbce070 "\016\021\275", 
          message_buffer = 0xbce070 "\016\021\275"}
        errcode = <optimized out>
        __PRETTY_FUNCTION__ = "_dl_open"
#16 0x00007fe698ba2f0c in dlopen_doit (a=a@entry=0x7fff2cfa53f0)
    at dlopen.c:56
        args = 0x7fff2cfa53f0
#17 0x00007fe6995344e1 in __GI__dl_catch_exception (
    exception=exception@entry=0x7fff2cfa5350, 
    operate=0x7fe698ba2eb0 <dlopen_doit>, args=0x7fff2cfa53f0)
    at dl-catch.c:237
        errcode = 32742
        c = {exception = 0x7fff2cfa5350, errcode = 0x7fff2cfa525c, env = {{
              __jmpbuf = {140733947990951, -8205280483937006913, 
                140733947990952, 140733947991120, 140628372068249, 26, 
                -8205280483886675265, -8209051060723037505}, 
              __mask_was_saved = 1701867311, __saved_mask = {__val = {
                  7795575260105503332, 2318343848216978025, 0, 
                  3275075746882220644, 3344329973722608228, 
                  7957404669980602227, 2336916790227006575, 
                  8007510524338202739, 7594793505862806114, 
                  8295752894955283820, 7308332182666765173, 140628372068249, 
                  6150265499241882368, 140628372068275, 18446744073709550840, 
                  2}}}}}
        old = 0x0
#18 0x00007fe699534603 in _dl_catch_error (objname=0x7fff2cfa53a8, 
    errstring=0x7fff2cfa53b0, mallocedp=0x7fff2cfa53a7, 
    operate=<optimized out>, args=<optimized out>) at dl-catch.c:256
        exception = {
          objname = 0x1a <error: Cannot access memory at address 0x1a>, 
          errstring = 0x7fe698bb6e53 <__GI___libc_free+115> "d\211+H\203\304\030[]\303\017\037", message_buffer = 0xbce070 "\016\021\275"}
        errorcode = <optimized out>
#19 0x00007fe698ba29df in _dlerror_run (
    operate=operate@entry=0x7fe698ba2eb0 <dlopen_doit>, 
    args=args@entry=0x7fff2cfa53f0) at dlerror.c:138
        result = <optimized out>
        objname = 0xbce08f "pk45dyapjxvwjn3rxfmqsvln73-xorg-server-21.1.8/bin/Xorg"
        errstring = 0xbce070 "\016\021\275"
        malloced = true
        errcode = <optimized out>
#20 0x00007fe698ba2fc1 in dlopen_implementation (dl_caller=<optimized out>, 
    mode=<optimized out>, file=<optimized out>) at dlopen.c:71
        args = {
          file = 0x7fff2cfa5450 "/run/opengl-driver/lib/dri/zink_dri.so", 
          mode = 258, new = 0xbd0ae0, 
          caller = 0x7fe69829448e <loader_open_driver_lib+190>}
#21 ___dlopen (file=<optimized out>, mode=<optimized out>) at dlopen.c:81
No locals.
#22 0x00007fe69829448e in loader_open_driver_lib ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#23 0x00007fe698294629 in loader_open_driver ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#24 0x00007fe698292ce7 in dri_screen_create_for_driver ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#25 0x00007fe698292ec0 in dri_screen_create_sw ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#26 0x00007fe6982930ab in dri_device_create ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#27 0x00007fe69829177c in find_backend ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#28 0x00007fe6982918b4 in gbm_create_device ()
   from /nix/store/xhnka6whsm4630nijgh6qlksrg9aqv5x-mesa-23.1.5/lib/libgbm.so.1
No symbol table info available.
#29 0x00007fe6982a84c1 in glamor_egl_init ()
   from /nix/store/y73s2spk45dyapjxvwjn3rxfmqsvln73-xorg-server-21.1.8/lib/xorg/modules/libglamoregl.so
No symbol table info available.
#30 0x00007fe6982e27b3 in PreInit ()
   from /nix/store/y73s2spk45dyapjxvwjn3rxfmqsvln73-xorg-server-21.1.8/lib/xorg/modules/drivers/modesetting_drv.so
No symbol table info available.
#31 0x0000000000488b93 in InitOutput ()
No symbol table info available.
#32 0x00000000004494c0 in dix_main ()
No symbol table info available.
#33 0x00007fe698b44ace in __libc_start_call_main (
    main=main@entry=0x432760 <main>, argc=argc@entry=23, 
    argv=argv@entry=0x7fff2cfa68e8)
    at ../sysdeps/nptl/libc_start_call_main.h:58
        self = <optimized out>
        result = <optimized out>
        unwind_buf = {cancel_jmp_buf = {{jmp_buf = {140733947996392, 
                8205177176143907519, 0, 140733947996584, 6541560, 
                140628391780352, -8205280482185884993, -8209054677562996033}, 
              mask_was_saved = 0}}, priv = {pad = {0x0, 0x0, 0x7fff2cfa68e8, 
              0x17}, data = {prev = 0x0, cleanup = 0x0, 
              canceltype = 754608360}}}
        not_first_call = <optimized out>
#34 0x00007fe698b44b89 in __libc_start_main_impl (main=0x432760 <main>, 
    argc=23, argv=0x7fff2cfa68e8, init=<optimized out>, fini=<optimized out>, 
    rtld_fini=<optimized out>, stack_end=0x7fff2cfa68d8)
    at ../csu/libc-start.c:360
No locals.
#35 0x0000000000432795 in _start ()
No symbol table info available.

```
Update: I am looking at the patchelf stuff in `pkgs/development/libraries/mesa/default.nix` right now

https://github.com/NixOS/nixpkgs/blob/fca3220c4c58ed7c20fe0a48c93b06de8387adc3/pkgs/development/libraries/mesa/default.nix#L326-L336

So after the cairo bump (d8c1475a34d94d4ee1dbd2d74ec91b2343b2e931, where X crashes):
```
$ patchelf --print-rpath ./result-drivers/lib/dri/zink_dri.so
:/nix/store/5mznz3wzrirvjf1fjf5jfmsk50iyrdji-mesa-23.1.5-drivers/lib:/nix/store/9nwvvxfgsrx610qa0gqfqxshnlarcgiq-vulkan-loader-1.3.261/lib
```
Before the cairo bump (e7f38be3775bab9659575f192ece011c033655f0, where X works):
```
$ patchelf --print-rpath ./result-drivers/lib/dri/zink_dri.so
/nix/store/ryxylchjvszqhjx97pzsbp8lkyd717ac-mesa-23.1.5/lib:/nix/store/dr4zm6vglnahb9pcgc3zwcyq0jd4lb4w-llvm-15.0.7-lib/lib:/nix/store/ms04w36fj5v565h4sr1giig9ilkhmx4z-expat-2.5.0/lib:/nix/store/i039srr9s4li309rclbm3421ifavgl0g-zlib-1.2.13/lib:/nix/store/gvmrpcdrm4mwpy6yyxsx122ynmjb1avn-libxcb-1.15/lib:/nix/store/8mhbsswjirykdzfxg0n0r727b7nxpi1b-libelf-0.8.13/lib:/nix/store/dvs7qzvzhp1ff2n17ypih5pjhqjv93j8-zstd-1.5.5/lib:/nix/store/k361fgvwa90skxlpzi0fxwcnnz5gf6z0-lm-sensors-3.6.0/lib:/nix/store/nd1w61rrivwhb666fzz1mdp178dzbm57-libdrm-2.4.115/lib:/nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib:/nix/store/ci51zm09w9skb92zkc5x9x2vr1pkb0h6-gcc-12.3.0-lib/lib:/nix/store/yxr5a10qsh64h0h82c89j3fj1v281p90-mesa-23.1.5-drivers/lib:/nix/store/i8zv7i47pj23gkmr0v6l5c49h3hwl0q0-vulkan-loader-1.3.261/lib
```
cc mesa maintainers @primeos @vcunat I decided I don't know much here, any ideas what can be the cause here (and probably https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1695809990)? Doing `patchelf --add-rpath $out/lib $drivers/lib/dri/zink_dri.so` seems to unbreak `nixosTests.xterm`, at least.

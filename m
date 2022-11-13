From: "gou4shi1" <gou4shi1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 13 Nov 2022 17:06:51 +0000
Message-ID: <153072.c1312777799@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1312777799
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using lightdm+light-locker+xfce4+i3 on NixOS, I manually patched this PR to my nix files. If I lock the remote desktop in nomachine, the xserver will crash:
```
ov 14 00:33:19 cgq-wr-workstation systemd-logind[855]: New session c80 of user lightdm.
Nov 14 00:33:19 cgq-wr-workstation systemd[1]: Finished User Runtime Directory /run/user/78.
Nov 14 00:33:19 cgq-wr-workstation systemd[1]: Starting User Manager for UID 78...
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: pam_unix(systemd-user:session): session opened for user lightdm(uid=78) by (uid=0)
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Queued start job for default target Main User Target.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Created slice User Application Slice.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Reached target Paths.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Reached target Timers.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Starting D-Bus User Message Bus Socket...
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Listening on Sound System.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Listening on D-Bus User Message Bus Socket.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Reached target Sockets.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Reached target Basic System.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Run user-specific NixOS activation was skipped because of a failed condition check (ConditionUser=!@system).
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Reached target Main User Target.
Nov 14 00:33:19 cgq-wr-workstation systemd[3437321]: Startup finished in 188ms.
Nov 14 00:33:19 cgq-wr-workstation systemd[1]: Started User Manager for UID 78.
Nov 14 00:33:19 cgq-wr-workstation systemd[1]: Started Session c80 of User lightdm.
Nov 14 00:33:20 cgq-wr-workstation systemd[3437321]: Created slice User Core Session Slice.
Nov 14 00:33:20 cgq-wr-workstation systemd[3437321]: Starting D-Bus User Message Bus...
Nov 14 00:33:20 cgq-wr-workstation systemd[3437321]: Started D-Bus User Message Bus.
Nov 14 00:33:20 cgq-wr-workstation dbus-daemon[3437329]: [session uid=78 pid=3437329] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.2'>
Nov 14 00:33:20 cgq-wr-workstation systemd[3437321]: Starting Virtual filesystem service...
Nov 14 00:33:20 cgq-wr-workstation dbus-daemon[3437329]: [session uid=78 pid=3437329] Successfully activated service 'org.gtk.vfs.Daemon'
Nov 14 00:33:20 cgq-wr-workstation systemd[3437321]: Started Virtual filesystem service.
Nov 14 00:33:40 cgq-wr-workstation systemd[1]: Started Process Core Dump (PID 3437428/UID 0).
Nov 14 00:33:41 cgq-wr-workstation systemd-coredump[3437429]: [🡕] Process 3429754 (X) of user 0 dumped core.
                                                              
                                                              Module linux-vdso.so.1 with build-id 7ee360307ba25bddd089a41c8fe5427604d7ea32
                                                              Module libpcre.so.1 without build-id.
                                                              Module libffi.so.8 without build-id.
                                                              Module libglib-2.0.so.0 with build-id 538272ff0210ccd7684076844a72b66ffa60bef7
                                                              Module libgobject-2.0.so.0 with build-id 3f3c9e93be437284ade4777ea7087afa5de97ba3
                                                              Module libgudev-1.0.so.0 without build-id.
                                                              Module libwacom.so.9 without build-id.
                                                              Module libevdev.so.2 without build-id.
                                                              Module libmtdev.so.1 without build-id.
                                                              Module libinput.so.10 without build-id.
                                                              Module libinput_drv.so without build-id.
                                                              Module libnvidia-glcore.so.515.48.07 with build-id 3b70a6428fe9eebb0f42d3ee81227f877bbb16be
                                                              Module libnvidia-tls.so.515.48.07 with build-id 49a02ec774cdfa043e3ce95652b5161601005094
                                                              Module libglxserver_nvidia.so with build-id a9fca87e5150260a9683f359a2a0dc8433354336
                                                              Module libwfb.so without build-id.
                                                              Module libfb.so without build-id.
                                                              Module librt.so.1 with build-id 8f96c8cd0fe8cadfeb644b9c09bc411ae389d397
                                                              Module nvidia_drv.so with build-id bda9953e74990bf8cb8bf7d677631273c35a9162
                                                              Module libxcb.so.1 without build-id.
                                                              Module libGLdispatch.so.0 without build-id.
                                                              Module libXext.so.6 without build-id.
                                                              Module libX11.so.6 without build-id.
                                                              Module libGLX.so.0 without build-id.
                                                              Module libGL.so.1 without build-id.
                                                              Module libglx.so without build-id.
                                                              Module libgpg-error.so.0 without build-id.
                                                              Module libgcrypt.so.20 without build-id.
                                                              Module libcap.so.2 without build-id.
                                                              Module liblz4.so.1 without build-id.
                                                              Module libzstd.so.1 without build-id.
                                                              Module libz.so.1 without build-id.
                                                              Module libpng16.so.16 without build-id.
                                                              Module libbz2.so.1 without build-id.
                                                              Module libfreetype.so.6 without build-id.
                                                              Module libfontenc.so.1 without build-id.
                                                              Module liblzma.so.5 without build-id.
                                                              Module libgcc_s.so.1 without build-id.
                                                              Module libdl.so.2 with build-id ee65858bad70782c28db27182096e32034dca88c
                                                              Module ld-linux-x86-64.so.2 with build-id ee237f4a6fcbda71ca5a936c29dd37fe13b77323
                                                              Module libc.so.6 with build-id fcc74e6d20f2fb15ea41bcd03c49d1a9f6a65ac7
                                                              Module libpthread.so.0 with build-id af59e9553922fae815e78b3d6081018b513f6809
                                                              Module libm.so.6 with build-id 6513a478668dcf256fbd43e001951badbdc0853e
                                                              Module libXdmcp.so.6 without build-id.
                                                              Module libxshmfence.so.1 without build-id.
                                                              Module libsystemd.so.0 without build-id.
                                                              Module libXau.so.6 without build-id.
                                                              Module libXfont2.so.2 without build-id.
                                                              Module libpixman-1.so.0 with build-id ed335f8d461bcef5ca5aec0502195f35207b53ed
                                                              Module libdrm.so.2 without build-id.
                                                              Module libpciaccess.so.0 without build-id.
                                                              Module libunwind.so.8 without build-id.
                                                              Module libcrypto.so.1.1 with build-id 126763365b8aa7c6553649dbef1e66396a7e050d
                                                              Module libudev.so.1 without build-id.
                                                              Module libdbus-1.so.3 without build-id.
                                                              Module Xorg without build-id.
                                                              Stack trace of thread 3429754:
                                                              #0  0x00007f9fb8da1c1f __pthread_kill_implementation (libc.so.6 + 0x87c1f)
                                                              #1  0x00007f9fb8d57042 raise (libc.so.6 + 0x3d042)
                                                              #2  0x00007f9fb8d4249c abort (libc.so.6 + 0x2849c)
                                                              #3  0x00000000005a5cfa OsAbort (Xorg + 0x1a5cfa)
                                                              #4  0x00000000005ab413 AbortServer (Xorg + 0x1ab413)
                                                              #5  0x00000000005ac3a6 FatalError (Xorg + 0x1ac3a6)
                                                              #6  0x00000000005a3089 OsSigHandler (Xorg + 0x1a3089)
                                                              #7  0x00007f9fb8d570e0 __restore_rt (libc.so.6 + 0x3d0e0)
                                                              #8  0x0000000000449658 DoFocusEvents (Xorg + 0x49658)
                                                              #9  0x000000000045325e DeactivateKeyboardGrab (Xorg + 0x5325e)
                                                              #10 0x0000000000532c4b ProcXIUngrabDevice (Xorg + 0x132c4b)
                                                              #11 0x0000000000442044 Dispatch (Xorg + 0x42044)
                                                              #12 0x0000000000446045 dix_main (Xorg + 0x46045)
                                                              #13 0x00007f9fb8d43237 __libc_start_call_main (libc.so.6 + 0x29237)
                                                              #14 0x00007f9fb8d432f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                                                              #15 0x000000000042f801 _start (Xorg + 0x2f801)
                                                              
                                                              Stack trace of thread 3429813:
                                                              #0  0x00007f9fb8e222cf epoll_wait (libc.so.6 + 0x1082cf)
                                                              #1  0x00000000005a39c7 ospoll_wait (Xorg + 0x1a39c7)
                                                              #2  0x00000000005a1141 InputThreadDoWork (Xorg + 0x1a1141)
                                                              #3  0x00007f9fb8d9fff2 start_thread (libc.so.6 + 0x85ff2)
                                                              #4  0x00007f9fb8e22bfc __clone3 (libc.so.6 + 0x108bfc)
                                                              ELF object binary architecture: AMD x86-64
Nov 14 00:33:41 cgq-wr-workstation systemd[1]: systemd-coredump@22-3437428-0.service: Deactivated successfully.
Nov 14 00:33:41 cgq-wr-workstation systemd[1]: systemd-coredump@22-3437428-0.service: Consumed 1.163s CPU time, no IP traffic.
Nov 14 00:33:41 cgq-wr-workstation warpd[3430428]: X connection to :0 broken (explicit kill or server shutdown).
```

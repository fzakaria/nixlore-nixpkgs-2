From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio crashes all desktops back to login manager
Date: Wed, 19 Jan 2022 12:16:57 +0000
Message-ID: <153170.c1016411514@nixpkgs.nixlore.dev>
In-Reply-To: <153170@nixpkgs.nixlore.dev>
References: <153170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153170#issuecomment-1016411514
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to extract an error out of journalctl

```
Jan 19 12:10:06 aiur xmonad[130268]: [2022-01-19 12:10:06.901 float-engine-communication error] Error launching or running the engine process: Process exited with an error: 1 (Exit value: 1)
Jan 19 12:10:06 aiur xmonad[130268]: [2022-01-19 12:10:06.903 float-main-app error] Could not locate engine crash report file at path /home/lc/.BitwigStudio/BITWIG_ENGINE_CRASH.txt.
Jan 19 12:10:06 aiur systemd-coredump[130401]: [🡕] Process 126116 (X) of user 1000 dumped core.

                                               Found module linux-vdso.so.1 with build-id: fedc592c74dc02177bbe8e335ca46276f8f7d61a
                                               Found module libpcre.so.1 without build-id.
                                               Found module libffi.so.8 without build-id.
                                               Found module libglib-2.0.so.0 with build-id: cc0867e71fa46a7a88e3b212a8daa0c84facb216
                                               Found module libgobject-2.0.so.0 with build-id: 47b4449a5b655563e6412d98eccfb3eb6473b480
                                               Found module libgudev-1.0.so.0 without build-id.
                                               Found module libwacom.so.9 without build-id.
                                               Found module libevdev.so.2 without build-id.
                                               Found module libmtdev.so.1 without build-id.
                                               Found module libinput.so.10 without build-id.
                                               Found module libinput_drv.so without build-id.
                                               Found module libnvidia-glcore.so.495.46 with build-id: 8113b84202e276df12ecc4fc58788506fd5ba386
                                               Found module libnvidia-tls.so.495.46 with build-id: 59f61b3d522665be01a2429d278e7892f4e56e41
                                               Found module libglxserver_nvidia.so with build-id: b448f7b6982718772d814f0b5fd3a01a9c226578
                                               Found module libwfb.so without build-id.
                                               Found module libfb.so without build-id.
                                               Found module nvidia_drv.so with build-id: c0f43c87bd9d909d127cd02f169aace2269ffe5d
                                               Found module libxcb.so.1 without build-id.
                                               Found module libGLdispatch.so.0 without build-id.
                                               Found module libXext.so.6 without build-id.
                                               Found module libX11.so.6 without build-id.
                                               Found module libGLX.so.0 without build-id.
                                               Found module libGL.so.1 without build-id.
                                               Found module libglx.so without build-id.
                                               Found module libgpg-error.so.0 without build-id.
                                               Found module libgcrypt.so.20 without build-id.
                                               Found module libcap.so.2 without build-id.
                                               Found module liblz4.so.1 without build-id.
                                               Found module libzstd.so.1 without build-id.
                                               Found module libz.so.1 without build-id.
                                               Found module libpng16.so.16 without build-id.
                                               Found module libbz2.so.1 without build-id.
                                               Found module libfreetype.so.6 without build-id.
                                               Found module libfontenc.so.1 without build-id.
                                               Found module liblzma.so.5 without build-id.
                                               Found module libgcc_s.so.1 without build-id.
                                               Found module ld-linux-x86-64.so.2 with build-id: a799881c2c968a73ad9a4b97e58d47c1c4e22aaf
                                               Found module librt.so.1 with build-id: e4de41dbc4ced741cc6512fb56f5fc2f68202f20
                                               Found module libc.so.6 with build-id: 1a840e5b29a4f81b213956c93c630308ee363f48
                                               Found module libpthread.so.0 with build-id: 599dee78d5c0c99fd6dd14898d3eb9f8504d1e0e
                                               Found module libm.so.6 with build-id: d6b606266f360bba29637ca393f9f4147cbfdb4d
                                               Found module libXdmcp.so.6 without build-id.
                                               Found module libxshmfence.so.1 without build-id.
                                               Found module libsystemd.so.0 without build-id.
                                               Found module libXau.so.6 without build-id.
                                               Found module libXfont2.so.2 without build-id.
                                               Found module libpixman-1.so.0 with build-id: fe6566783ba4cd9ae879ff6cde5c8dcfe3fe25fa
                                               Found module libdrm.so.2 without build-id.
                                               Found module libpciaccess.so.0 without build-id.
                                               Found module libunwind.so.8 without build-id.
                                               Found module libdl.so.2 with build-id: b25d5848157ba9d565c58fe501a769ca4b54dd39
                                               Found module libcrypto.so.1.1 with build-id: 862df32ecdc35b96fb4f19208a3c46bbb59edf38
                                               Found module libudev.so.1 without build-id.
                                               Found module libdbus-1.so.3 without build-id.
                                               Found module Xorg without build-id.
                                               Stack trace of thread 126116:
                                               #0  0x00007f2dc7b60baa raise (libc.so.6 + 0x3bbaa)
                                               #1  0x00007f2dc7b4b523 abort (libc.so.6 + 0x26523)
                                               #2  0x00000000005a626a OsAbort (Xorg + 0x1a626a)
                                               #3  0x00000000005aba23 AbortServer (Xorg + 0x1aba23)
                                               #4  0x00000000005ac776 FatalError (Xorg + 0x1ac776)
                                               #5  0x00000000005a354c OsSigHandler (Xorg + 0x1a354c)
                                               #6  0x00007f2dc7cfcee0 n/a (libpthread.so.0 + 0x12ee0)

                                               Stack trace of thread 126119:
                                               #0  0x00007f2dc7cfbe02 __lll_lock_wait (libpthread.so.0 + 0x11e02)
                                               #1  0x00007f2dc7cf4ee4 __pthread_mutex_lock (libpthread.so.0 + 0xaee4)
                                               #2  0x00000000005a1510 input_lock (Xorg + 0x1a1510)
                                               #3  0x00000000005a17d1 InputReady (Xorg + 0x1a17d1)
                                               #4  0x00000000005a3f01 ospoll_wait (Xorg + 0x1a3f01)
                                               #5  0x00000000005a1609 InputThreadDoWork (Xorg + 0x1a1609)
                                               #6  0x00007f2dc7cf2d40 start_thread (libpthread.so.0 + 0x8d40)
                                               #7  0x00007f2dc7c1f43f __clone (libc.so.6 + 0xfa43f)
Jan 19 12:10:06 aiur systemd[1]: systemd-coredump@8-130400-0.service: Deactivated successfully.
Jan 19 12:10:06 aiur at-spi-bus-launcher[130325]: X connection to :1 broken (explicit kill or server shutdown).
Jan 19 12:10:06 aiur xmonad[130046]: X connection to :1 broken (explicit kill or server shutdown).
Jan 19 12:10:06 aiur xmonad[129972]: X connection to :1 broken (explicit kill or server shutdown).
Jan 19 12:10:06 aiur xmonad[130268]: [2022-01-19 12:10:06.970 float-engine-communication info] Engine process successfully started
Jan 19 12:10:06 aiur xmonad[130268]: [2022-01-19 12:10:06.992 base-util info] Updating index /nix/store/c436x7bbi46k9nkyn4lh5ynsm04scpi0-bitwig-studio-4.1.2/libexec/Library/devices for phase devices: time=14.972>
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.002 base-util info] Updating index /nix/store/c436x7bbi46k9nkyn4lh5ynsm04scpi0-bitwig-studio-4.1.2/libexec/Library/modulators for phase devices: time=8.9>
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.021 base-util info] Updating index /nix/store/c436x7bbi46k9nkyn4lh5ynsm04scpi0-bitwig-studio-4.1.2/libexec/Library/modules for phase devices: time=18.794>
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.022 base-util info] Updating index /home/lc/Bitwig Studio/Library for phase projects: time=0.508847
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.023 base-util info] Updating index /home/lc/Bitwig Studio/Projects for phase projects: time=0.41435
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.023 base-util info] Updating index /home/lc/Bitwig Studio/Library for phase audio: time=0.270669
Jan 19 12:10:07 aiur xmonad[126133]: X connection to :1 broken (explicit kill or server shutdown).
Jan 19 12:10:07 aiur xmonad[129905]: X connection to :1 broken (explicit kill or server shutdown).
Jan 19 12:10:07 aiur systemd[2574]: Stopped target Current graphical user session.
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.245 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/samples for phase audio: time=221.20111
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.260 float-document-master error] Error launching or running engine for project New 1: Process exited with an error: 1 (Exit value: 1)
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.260 float-gui-widgets info] Closing audio IO device ...
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.272 ramona-server error] Connection broken with client:
Jan 19 12:10:07 aiur xmonad[130268]:         java.io.EOFException
Jan 19 12:10:07 aiur xmonad[130268]:         at com.bitwig.ramona.serial.yPi.FDj(SourceFile:263)
Jan 19 12:10:07 aiur xmonad[130268]:         at com.bitwig.ramona.serial.yPi.ymd(SourceFile:413)
Jan 19 12:10:07 aiur xmonad[130268]:         at cjm.w2Y(SourceFile:777)
Jan 19 12:10:07 aiur xmonad[130268]:         at cjm.vWs(SourceFile:599)
Jan 19 12:10:07 aiur xmonad[130268]:         at cjm.vWs(SourceFile:580)
Jan 19 12:10:07 aiur xmonad[130268]:         at com.bitwig.ramona.protocol.tFc.vWs(SourceFile:88)
Jan 19 12:10:07 aiur xmonad[130268]:         at ckh.Nxr(SourceFile:391)
Jan 19 12:10:07 aiur xmonad[130268]:         at cki.run(SourceFile:275)
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.276 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/presets for phase packages: time=31.32358
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.278 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/wavetables for phase packages: time=1.556909
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.281 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/multi-samples for phase packages: time=2.57786
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.281 notifications info] Some installed packages can be updated:
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.288 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/clips for phase packages: time=6.782359
Jan 19 12:10:07 aiur gdm-x-session[126114]: GLib: Source ID 2 was not found when attempting to remove it
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.289 base-util info] Updating index /home/lc/.BitwigStudio/installed-packages/1.0/templates for phase packages: time=0.454354
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.289 base-util info] Updating index /home/lc/Bitwig Studio/Library for phase wavetable: time=0.177765
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.289 base-util info] Updating index /home/lc/Bitwig Studio/Library for phase content: time=0.156755
Jan 19 12:10:07 aiur xmonad[130268]: [2022-01-19 12:10:07.290 base-util info] Updating index /home/lc/Bitwig Studio/Library for phase plugin_presets: time=0.150643
Jan 19 12:10:07 aiur gdm-password][126104]: pam_unix(gdm-password:session): session closed for user lc
```

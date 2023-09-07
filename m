From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rust-bindgen` build fails when missing `nix-support/libcxx-cxxflags`
Date: Thu, 07 Sep 2023 19:45:20 +0000
Message-ID: <251702.c1710683451@nixpkgs.nixlore.dev>
In-Reply-To: <251702@nixpkgs.nixlore.dev>
References: <251702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251702#issuecomment-1710683451
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

havent figured out yet why, but when building Mesa that way(which also seems to use bindgen) using the overlay it doesnt error on building, but crashes on running 
```
Sep 07 21:26:37 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Sep 07 21:26:37 nixos systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Sep 07 21:26:37 nixos systemd[1]: systemd-coredump@2-2604-0.service: Deactivated successfully.
Sep 07 21:26:37 nixos systemd-coredump[2605]: Process 2564 (X) of user 0 dumped core.
                                              
                                              Module libxml2.so.2 without build-id.
                                              Module libncursesw.so.6 without build-id.
                                              Module libstdc++.so.6 without build-id.
                                              Module libxcb-dri3.so.0 without build-id.
                                              Module libdrm_intel.so.1 without build-id.
                                              Module libdrm_nouveau.so.2 without build-id.
                                              Module libdrm_amdgpu.so.1 without build-id.
                                              Module libelf.so.0 without build-id.
                                              Module libdrm_radeon.so.1 without build-id.
                                              Module libsensors.so.5 without build-id.
                                              Module libffi.so.8 without build-id.
                                              Module libxcb-randr.so.0 without build-id.
                                              Module libexpat.so.1 without build-id.
                                              Module libepoxy.so.0 without build-id.
                                              Module libglamoregl.so without build-id.
                                              Module modesetting_drv.so without build-id.
                                              Module libxcb.so.1 without build-id.
                                              Module libGLdispatch.so.0 without build-id.
                                              Module libXext.so.6 without build-id.
                                              Module libX11.so.6 without build-id.
                                              Module libGLX.so.0 without build-id.
                                              Module libGL.so.1 without build-id.
                                              Module libglx.so without build-id.
                                              Module libgpg-error.so.0 without build-id.
                                              Module libbrotlicommon.so.1 without build-id.
                                              Module liblz4.so.1 without build-id.
                                              Module libzstd.so.1 without build-id.
                                              Module libgcrypt.so.20 without build-id.
                                              Module libbrotlidec.so.1 without build-id.
                                              Module libpng16.so.16 without build-id.
                                              Module libbz2.so.1 without build-id.
                                              Module libz.so.1 without build-id.
                                              Module libfreetype.so.6 without build-id.
                                              Module libfontenc.so.1 without build-id.
                                              Module liblzma.so.5 without build-id.
                                              Module libgcc_s.so.1 without build-id.
                                              Module libcap.so.2 without build-id.
                                              Module libXdmcp.so.6 without build-id.
                                              Module libxshmfence.so.1 without build-id.
                                              Module libsystemd.so.0 without build-id.
                                              Module libXau.so.6 without build-id.
                                              Module libXfont2.so.2 without build-id.
                                              Module libdrm.so.2 without build-id.
                                              Module libpciaccess.so.0 without build-id.
                                              Module libxcvt.so.0 without build-id.
                                              Module libunwind.so.8 without build-id.
                                              Module libudev.so.1 without build-id.
                                              Module libdbus-1.so.3 without build-id.
                                              Module Xorg without build-id.
                                              Stack trace of thread 2564:
                                              #0  0x00007ff2de656a8c __pthread_kill_implementation (libc.so.6 + 0x87a8c)
                                              #1  0x00007ff2de607c86 raise (libc.so.6 + 0x38c86)
                                              #2  0x00007ff2de5f18ba abort (libc.so.6 + 0x228ba)
                                              #3  0x00000000005b8eba OsAbort (Xorg + 0x1b8eba)
                                              #4  0x00000000005be4d3 AbortServer (Xorg + 0x1be4d3)
                                              #5  0x00000000005bf445 FatalError (Xorg + 0x1bf445)
                                              #6  0x00000000005b63f8 OsSigHandler (Xorg + 0x1b63f8)
                                              #7  0x00007ff2de607d30 __restore_rt (libc.so.6 + 0x38d30)
                                              #8  0x00007ff2dce9d000 n/a (radeonsi_dri.so + 0x126e000)
                                              ELF object binary architecture: AMD x86-64


```

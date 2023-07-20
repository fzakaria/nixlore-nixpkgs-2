From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Thu, 20 Jul 2023 07:44:33 +0000
Message-ID: <243372.c1643438570@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1643438570
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error happens on VSCodium where running with `NIXOS_OZONE_WL=1` on Wayland frequently crashes on startup.
`strace`ing `codium --verbose` yields a lot of `openat(AT_FDCWD, "/nix/store/.../lib/libGLESv2.so.2", ...) = -1 ENOENT` lines before the logged error, including this particularly interesting one:

`openat(AT_FDCWD, "/nix/store/kkb8w8jg1as4n9hqn4638pds7m544xzs-vscodium-1.80.0.23188/lib/vscode/libGLESv2.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)`
The file `/nix/store/kkb8w8jg1as4n9hqn4638pds7m544xzs-vscodium-1.80.0.23188/lib/vscode/libGLESv2.so.2` doesn't actually exist, only `/nix/store/kkb8w8jg1as4n9hqn4638pds7m544xzs-vscodium-1.80.0.23188/lib/vscode/libGLESv2.so` does, so apparently VSCodium is looking for `libGLESv2.so.2` while only `libGLESv2.so` is vendored.

If `libglvnd` is added to the `LD_LIBRARY_PATH`, `/nix/store/4a2wldbmd9pmnkkv3ayn6gzl2hj2v2xh-libglvnd-1.6.0/lib/libGLESv2.so.2` is found as a symlink to the actual library and `strace`ing again confirms that this library is loaded by VSCodium.

Edit: Adding `ln -sf libGLESv2.so $out/lib/vscode/libGLESv2.so.2` to `postInstall` fails with different error messages, so probably there's something broken with the vendored library:
```
[108323:0720/095401.685910:ERROR:gpu_init.cc(523)] Passthrough is not supported, GL is egl, ANGLE is                                                                                                              
[108323:0720/095401.686043:ERROR:gl_surface_egl.cc(324)] No suitable EGL configs found.                                                                                                                           
[108323:0720/095401.686078:ERROR:gl_display.cc(508)] EGL Driver message (Error) eglCreatePbufferSurface: eglCreatePbufferSurface                                                                                  
[108323:0720/095401.686100:ERROR:gl_surface_egl.cc(1111)] eglCreatePbufferSurface failed with error EGL_BAD_CONFIG                                                                                                
[108323:0720/095401.686122:ERROR:gpu_info_collector.cc(80)] gl::GLContext::CreateOffscreenGLSurface failed                                                                                                        
[108323:0720/095401.686143:ERROR:gpu_info_collector.cc(348)] Could not create surface for info collection.                                                                                                        
[108323:0720/095401.686187:ERROR:gpu_init.cc(87)] CollectGraphicsInfo failed.                                                                                                                                     
[108323:0720/095401.687193:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
```

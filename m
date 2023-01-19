From: "m5x" <m5x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi fails to build because of missing "EGL/eglextchromium.h"
Date: Thu, 19 Jan 2023 10:38:23 +0000
Message-ID: <211558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211558
X-GitHub-Login: m5x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `kodi` to `environment.systemPackages` list in configuration.nix
2. run `nixos-rebuild switch`

### Build log
```
...
[  4%] Built target pack-skins
[  4%] Built target crossguid
[  4%] Building CXX object build/network/httprequesthandler/python/CMakeFiles/network_httprequesthandlers_python.dir/HTTPPythonInvoker.cpp.o
[  4%] Building CXX object build/network/httprequesthandler/python/CMakeFiles/network_httprequesthandlers_python.dir/HTTPPythonWsgiInvoker.cpp.o
[  4%] Linking CXX static library network_httprequesthandlers_python.a
[  4%] Built target network_httprequesthandlers_python
[  5%] Building CXX object build/cores/RetroPlayer/process/X11/CMakeFiles/rp-process-x11.dir/RPProcessInfoX11.cpp.o
[  5%] Linking CXX static library rp-process-x11.a
[  5%] Built target rp-process-x11
[  5%] Building CXX object build/cores/VideoPlayer/Process/X11/CMakeFiles/processX11.dir/ProcessInfoX11.cpp.o
[  5%] Linking CXX static library processX11.a
[  5%] Built target processX11
[  5%] Building CXX object build/windowing/X11/CMakeFiles/windowing_X11.dir/GLContextEGL.cpp.o
In file included from /build/source/xbmc/windowing/X11/GLContextEGL.cpp:16:
/build/source/xbmc/windowing/X11/GLContextEGL.h:16:10: fatal error: EGL/eglextchromium.h: No such file or directory
   16 | #include <EGL/eglextchromium.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [build/windowing/X11/CMakeFiles/windowing_X11.dir/build.make:76: build/windowing/X11/CMakeFiles/windowing_X11.dir/GLContextEGL.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5054: build/windowing/X11/CMakeFiles/windowing_X11.dir/all] Error 2
make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/6g0ljp50j9y7mfs8i4lmli2lspiv6mx1-kodi-19.5.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/q7ngwycy36cm2zjyp9hr6x21gqisvg3s-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h0q80zrc3gbgbs2a4yj7kkd2yw4818mz-nixos-system-nixTest-23.05pre443927.6dccdc45851.drv' failed to build
```
### Additional context
Tried on two nixos machines, both on unstable channel.

### Notify maintainers

@aanderse
@cpages
@edwtjo
@minijackson
@peterhoeg
@sephalon

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre443927.6dccdc45851`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211558

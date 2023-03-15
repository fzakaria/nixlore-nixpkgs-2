From: "kindrowboat" <kindrowboat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lbreakouthd fails to launch with "libGL error: MESA-LOADER: failed to open iris"
Date: Wed, 15 Mar 2023 01:20:47 +0000
Message-ID: <221250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221250
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
lbreakouthd fails to launch with "libGL error: MESA-LOADER: failed to open iris"

### Steps To Reproduce
Steps to reproduce the behavior:
1. install lbreaouthd with `nix-shell -p lbreakouthd`
2. run `lbreakouthd`

### Expected behavior
lbreakouthd launches

### Screenshots
```
kindrobot@framework2 ~> nix-shell -p lbreakouthd
[nix-shell:~]$ LIBGL_DEBUG=verbose lbreakouthd
lbreakouthd 1.0.10
Copyright 2018-2022 Michael Speck
Published under GNU GPL
---
Loading configuration /home/kindrobot/.lbreakouthd/lbreakouthd.conf
ERROR: tools.cpp:52: FileParser(): Could not open /home/kindrobot/.lbreakouthd/lbreakouthd.conf
Loading hiscores /nix/store/dnrq11szvaiqhasa7zwz5pw55brk42rg-lbreakouthd-1.0.10/var/lbreakouthd.hscr
Initializing SDL
Mixer opened (16 channels, 1024 buf size)
No game controller found...
Initializing View (Theme=Standard, Resolution=0)
Fullscreen resolution not 16:9! Using 2256x1269
Scale factor x100: 260
Brick screen size: 104x52
Creating main window with 2256x1269, fullscreen=1
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/kindrobot/.drirc: No such file or directory.
libGL: using driver i915 for 17
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/kindrobot/.drirc: No such file or directory.
libGL: using driver i915 for 17
libGL: pci id for fd 17: 8086:4626, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so)
libGL error: MESA-LOADER: failed to open iris: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: iris
libGL: using driver i915 for 17
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/kindrobot/.drirc: No such file or directory.
libGL: using driver i915 for 17
libGL: pci id for fd 17: 8086:4626, driver iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/iris_dri.so: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so)
libGL error: MESA-LOADER: failed to open iris: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: iris
libGL: MESA-LOADER: failed to open /run/opengl-driver/lib/dri/swrast_dri.so: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so)
libGL error: MESA-LOADER: failed to open swrast: /nix/store/5lp5v0sa76mhvc42bdc4z8vxwysp18r9-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/1a31x70as21dm8dbl25h1qqvy5if4qsi-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  152 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  355
  Current serial number in output stream:  356
```

### Additional context
Framework laptop with intel graphics.

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1, NixOS, 23.05 (Stoat), 23.05.20230228.68196a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221250

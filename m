From: "resolritter" <resolritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libva errors due to missing dependency on google-chrome
Date: Thu, 01 Apr 2021 12:23:39 +0000
Message-ID: <118240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118240
X-GitHub-Login: resolritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

when launching google-chrome

```
libva error: dlopen of /usr/lib/dri/radeonsi_drv_video.so failed: libLLVM-11.so: cannot open shared object file: No such file or directory
```

libva on google-chrome: 
https://github.com/NixOS/nixpkgs/blob/04a2b269d8921505a2969fc9ec25c1f517f2b307/pkgs/applications/networking/browsers/google-chrome/default.nix#L44

apparently the LLVM dependencies are included on Chromium, but not Chrome?

https://github.com/NixOS/nixpkgs/blob/04a2b269d8921505a2969fc9ec25c1f517f2b307/pkgs/applications/networking/browsers/chromium/default.nix#L29

**To Reproduce**
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix-env -iA nixpkgs.google-chrome`
2. run `google-chrome-stable`

**Expected behavior**

Error shouldn't happen

**Additional context**

```
> uname -m
x86_64
```

```
> lshw -class display
  *-display                 
       description: VGA compatible controller
       product: Vega 10 XL/XT [Radeon RX Vega 56/64]
       vendor: Advanced Micro Devices, Inc. [AMD/ATI]
       physical id: 0
       bus info: pci@0000:2b:00.0
       version: c3
       width: 64 bits
       clock: 33MHz
       capabilities: vga_controller bus_master cap_list rom
       configuration: driver=amdgpu latency=0
```

**Notify maintainers**

@primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118240

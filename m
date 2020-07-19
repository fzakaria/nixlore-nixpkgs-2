From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS application are unable to find OpenGL drivers
Date: Sun, 19 Jul 2020 21:37:25 +0000
Message-ID: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Despite having specified the wanted graphic drivers in `configuration.nix`:
```
services.xserver.videoDrivers = [ "amdgpu" "radeon" "cirrus" "vesa" "nouveau" ];
```

...the applications just fall back to llvmpipe (meaning, no GPU used at all):
```
$ glxinfo | grep OpenGL
OpenGL vendor string: VMware, Inc.
OpenGL renderer string: llvmpipe (LLVM 7.1, 128 bits)
OpenGL core profile version string: 3.3 (Core Profile) Mesa 19.1.5
OpenGL core profile shading language version string: 3.30
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 3.1 Mesa 19.1.5
OpenGL shading language version string: 1.40
OpenGL context flags: (none)
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.0 Mesa 19.1.5
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.00
OpenGL ES profile extensions:
```

Note that vmware does not even exist in the drivers I specified, yet the applications still find it somewhere. Needless to say, 3D-gaming is incredibly slow.

And running `hwinfo --gfxcard` somehow lists the drivers that I want to use, despite `glxinfo` being unable to do that:
```
$ hwinfo --gfxcard | grep Driver
  Driver: "nouveau"
  Driver Modules: "nouveau"
  Driver: "amdgpu"
  Driver Modules: "amdgpu"
```

(It said this even before I added `services.xserver.videoDrivers` to `configuration.nix`)


**To Reproduce**
Steps to reproduce the behavior:
1. Enable x11 and xfce
2. install and run `hwinfo --gfxcard` and add the drivers it says to `services.xserver.videoDrivers`
3. if it still does not appear, you could try to add the rest of my OpenGL configuration, described in additional context (EDIT: you need to set it, otherwise won't happen)

**Expected behavior**
`glxinfo` returning info for (at least) two renderers, one for each GPU. And programs to use them.

**Additional context**
I don't know if this is related, but I post it in case it is. I have added this to `configuration.nix` to combat other problems I've had with OpenGL:

EDIT: confirmed to be related.

```
hardware.opengl.package = (import (pkgs.fetchzip {
      name = "old-nixpkgs";
      url = "https://github.com/NixOS/nixpkgs/archive/0a11634a29c1c9ffe7bfa08fc234fef2ee978dbb.tar.gz";
     sha256 = "0vj5k3djn1wlwabzff1kiiy3vs60qzzqgzjbaiwqxacbvlrci10y";
  }) {}).mesa.drivers;
  hardware.opengl.driSupport32Bit = true;
```

I use an older Mesa because I had serious graphical glitches in xfce (starting from second login for each user account) with the current NixOS Mesa. This fixed it.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.44, NixOS, 20.03.2107.70717a337f7 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels: `"nixpkgs-20.09pre234797.206dc0cfacd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: nixos.mesa
```


Any help to get GPUs working appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93489

From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 16:33:15 +0000
Message-ID: <138180.c974223403@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974223403
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was posted as a question and quoted and it is unclear if more recent patch releases of 470 for example can work with egl-wayland-1.1.9; In particular it would be great if someone could test:

I don't see a package for 460 in nixpkgs-unstable. However, I tested 470 by setting `hardware.nvidia.package = pkgs.linuxPackages.nvidiaPackages.legacy_470`.

```
saya :: ~ » glxinfo
name of display: :0
display: :0  screen: 0
direct rendering: Yes
server glx vendor string: SGI
server glx version string: 1.4
server glx extensions:
  (snip)
client glx vendor string: NVIDIA Corporation
client glx version string: 1.4
client glx extensions:
  (snip)
GLX version: 1.4
GLX extensions:
  (snip)
Memory info (GL_NVX_gpu_memory_info):
    Dedicated video memory: 24576 MB
    Total available memory: 24576 MB
    Currently available dedicated video memory: 22932 MB
OpenGL vendor string: NVIDIA Corporation
OpenGL renderer string: NVIDIA GeForce RTX 3090/PCIe/SSE2
OpenGL core profile version string: 4.6.0 NVIDIA 470.86
OpenGL core profile shading language version string: 4.60 NVIDIA
```
eglinfo reports similar results. Steam still works; so do games such as Satisfactory (Vulkan, via Proton), Carrier Command 2 (DirectX, ditto) and Oxygen Not Included (native). Firefox rendering performance is noticably inferior, mostly on Github (d'oh), but you can't have everything. Also, I was able to bring Firefox up to par by force-enabling Webrender.

(That being par for the 490 driver, which is still vastly inferior to Firefox on Windows. Different discussion.)

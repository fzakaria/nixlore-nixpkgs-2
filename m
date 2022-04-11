From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma: Doesn't install packages needed for Info Center
Date: Mon, 11 Apr 2022 20:37:33 +0000
Message-ID: <168320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168320
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plasma's Info Center requires some tools to display some types of information, which aren't installed by `services.xserver.desktopManager.plasma5.enable`. These are:

- `lspci` (Devices->PCI)
- `clinfo` (Graphics->OpenCL)
- `eglinfo` (Graphics->OpenGL (EGL))
- `glxinfo` (Graphics->OpenGL (GLX))
- `vulkaninfo` (Graphics->Vulkan)
- `wayland-info` (Graphics->Wayland)
- ~`xdpyinfo` (Graphics->X-Server)~

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Plasma with `services.xserver.desktopManager.plasma5.enable`;
2. On Plasma, open Info Center;
3. Open one of the menus above;
4. Info Center will complain that the executable needed to show the information could not be found.

### Expected behavior
The tools are found by Info Center, and it will show the information.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168320

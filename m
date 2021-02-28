From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Sun, 28 Feb 2021 18:51:49 +0000
Message-ID: <114024.c787501769@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-787501769
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My steam games crash with DirectX errors when I try to use these changes on nixos 20.09. I've overridden `steam`, `steam-run` and `steam-run-native` with versions from `nixpkgs-unstable`. I've also added `programs.steam` to `disabledModules` and imported `<nixos-unstable/nixos/modules/programs/steam.nix>`.

When I launch games with the proton debug log, I see that DXVK cannot detect my graphics card. For the record, I am using an NVIDIA GTX 1080 Ti with the proprietary video driver. Some games used to run fine before I attempted to use this patch.
```
info:  Game: 100orange.exe^M
info:  DXVK: v1.7-8-g51531e4a7^M
info:  Built-in extension providers:^M
info:    Win32 WSI^M
info:    OpenVR^M
42486.015:00c0:00c4:trace:loaddll:load_native_dll Loaded L"C:\\windows\\system32\\openvr_api_dxvk.dll" at 0x1800000: native
warn:  OpenVR: Failed to initialize OpenVR^M
info:  Enabled instance extensions:^M
info:    VK_KHR_get_surface_capabilities2^M
info:    VK_KHR_surface^M
info:    VK_KHR_win32_surface^M
warn:  Skipping Vulkan 1.0 adapter: llvmpipe (LLVM 11.1.0, 256 bits)^M
warn:  DXVK: No adapters found. Please check your device filter settings and Vulkan setup.^M
```
Am I doing something wrong in my config or is there a problem with the patch?

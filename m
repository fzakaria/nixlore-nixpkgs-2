From: "hnry" <hnry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium based browsers segfault under video playback
Date: Tue, 01 Aug 2023 16:42:05 +0000
Message-ID: <246605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246605
X-GitHub-Login: hnry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Chromium/Chrome packages segfaults under YouTube video playback in incognito mode. 
I am able to reproduce 100% on my system. 

However, I asked around for testing on other systems, NO issues on their end:
1. Arch system, Chromium (115.0.5790.110), Nvidia (535.86.05-2), x11
2. NixOS Unstable, Chromium (115.xx), Intel N/A
3. NixOS ???, Chromium (???), Nvidia (535.54.03)

All 4 versions tested to crash for me:
google-chrome-stable - Version 115.0.5790.110 (Official Build) (64-bit) , x11
google-chrome-beta - Version 116.0.5845.50 (Official Build) beta (64-bit) , x11
chromium - Version 115.0.5790.98 (Official Build) (64-bit) , x11
ungoogled-chromium - Version 115.0.5790.98 (Official Build, ungoogled-chromium) (64-bit)
nvidia - 535.86.05  

You **need** HW accel for video playback. Software won't crash.

Browser will crash with this:
```console
[0801/122512.053523:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0801/122512.053917:ERROR:process_memory_range.cc(75)] read out of range
Segmentation fault (core dumped)
```

Because of the Arch user who has a similar setup being fine, my best guess is it's something to do with build / deps?
Is it related to https://github.com/NixOS/nixpkgs/issues/243618#issuecomment-1637048768? 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Incognito mode
2. Goto https://www.youtube.com/watch?v=LXb3EKWsInQ in incognito mode and let it load / play.
4. Open a new window (Ctrl+N)

It'll either crash right away, or freeze and eventually crash. I've notice it crashing other times too, but this is the only one I've been able to 100% reproduce.

### Additional context
google-chrome-stable and beta were on my system already. Beta I've disabled all extensions and tested.
Chromium was tested with  `nix-shell -p chromium`
ungoogled chromium was tested with  `nix-shell -p ungoogled-chromium`

chrome://gpu results (specifically ungoogled-chromium, but more or less similar on all tests, main thing is hw accel on video playback):
```
Canvas: Hardware accelerated
Canvas out-of-process rasterization: Disabled
Direct Rendering Display Compositor: Disabled
Compositing: Hardware accelerated
Multiple Raster Threads: Enabled
OpenGL: Enabled
Rasterization: Hardware accelerated
Raw Draw: Disabled
Skia Graphite: Disabled
Video Decode: Hardware accelerated
Video Encode: Software only. Hardware acceleration disabled
Vulkan: Disabled
WebGL: Hardware accelerated
WebGL2: Hardware accelerated
WebGPU: Disabled
```

### Notify maintainers
@squalus @primeos @michaeladler @networkexception 


### Metadata
```console
» nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11.20230731.fb94249`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(h): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246605

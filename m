From: "jacobranson" <jacobranson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot / godot4 alsa-lib missing shared library libasound_module_pcm_pipewire.so
Date: Sun, 22 Jan 2023 17:28:19 +0000
Message-ID: <212141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212141
X-GitHub-Login: jacobranson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The godot and godot4 packages have no audio on non-NixOS systems due to an error about a missing shared library in alsa-lib.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a fresh VM of some non-NixOS distro. Fedora Workstation, for example.
2. Disable SE Linux (on systems where it is enabled).
3. Install Nix: `sh <(curl -L https://nixos.org/nix/install) --daemon`
4. Reboot
5. Make a Nix Shell with Godot: `nix-shell -p godot`
6. Run Godot using NixGL: `nix --extra-experimental-features "nix-command flakes" run --impure github:guibou/nixGL -- godot`

### Expected behavior
No errors appear about alsa, and the Godot engine is capable of producing sound.

### Screenshots
```bash
[jacobranson@fedora ~]$ nix-shell -p godot

[nix-shell:~]$ godot --version
3.5.1.stable.custom_build

[nix-shell:~]$ nix --extra-experimental-features "nix-command flakes" run --impure github:guibou/nixGL -- godot
Godot Engine v3.5.1.stable.custom_build - https://godotengine.org
OpenGL ES 3.0 Renderer: llvmpipe (LLVM 13.0.1, 256 bits)
Async. shader compilation: OFF
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/6fcsca4kygqb8ailz8df6fi0njqzs22f-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ERROR: Condition "status < 0" is true. Returned: ERR_CANT_OPEN
   at: init_device (drivers/alsa/audio_driver_alsa.cpp:89)
WARNING: All audio drivers failed, falling back to the dummy driver.
     at: initialize (servers/audio_server.cpp:222)
```
### Additional context
I have tried this package on NixOS unstable and 22.11, and have also tried godot4 package as well, same issue. This may be related to #187308 .

### Notify maintainers
@Twey
@shiryel

### Metadata
```bash
[jacobranson@fedora ~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.6-200.fc37.x86_64, Fedora Linux, 37 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212141

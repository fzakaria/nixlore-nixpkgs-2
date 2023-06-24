From: "ocelik94" <ocelik94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [vmware-guest] Graphical Issues in NixOS as VMware Guest Machine (mostly chromium and vscode)
Date: Sat, 24 Jun 2023 14:30:14 +0000
Message-ID: <239598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239598
X-GitHub-Login: ocelik94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
I am using NixOS on my guest machine, and I am experiencing some graphic related issues. Those issues seem to be related to chromium and electron (vscode) as I could see it only in those applications so far. You should look at the screenshots below, as those should explain my problem pretty good.

I did the following things:

- Configuring `virtualisation.vmware.guest.enable = true;`
- Configuring `videoDrivers = [ "vmware" ];`
- switch to unstable

I even have this issue in the gnome live-iso!

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create Guest with VMware
2. Run Gnome Live Iso of NixOS
3. Install VSCode with nix-shell vscode and you should experience my problem

This issue is definitly related to nixos! My setup is working flawless on arch and fedora

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/20594633/afa5652d-f6dd-4d60-b040-b89132a90700)
![image](https://github.com/NixOS/nixpkgs/assets/20594633/009d205a-97ae-4f02-a73b-7b454987e463)

### Metadata
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9, NixOS, 23.11 (Tapir), 23.11.20230623.3ae20aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```console
> inxi -Fz             
System:    Kernel: 6.3.9 x86_64 bits: 64 Desktop: N/A Distro: NixOS 23.11 (Tapir) 
Machine:   Type: Vmware System: VMware product: VMware20,1 v: N/A serial: <filter> 
           Mobo: Intel model: 440BX Desktop Reference Platform serial: <filter> UEFI: VMware 
           v: VMW201.00V.20904234.B64.2212051119 date: 12/05/2022 
CPU:       Info: 16-Core model: 12th Gen Intel Core i9-12900K bits: 64 type: MCP cache: L2: 30 MiB 
           Speed: 3187 MHz min/max: N/A Core speeds (MHz): 1: 3187 2: 3187 3: 3187 4: 3187 5: 3187 6: 3187 7: 3187 8: 3187 
           9: 3187 10: 3187 11: 3187 12: 3187 13: 3187 14: 3187 15: 3187 16: 3187 
Graphics:  Message: No device data found. 
           Display: x11 server: X.org 1.21.1.8 driver: loaded: vmware resolution: <missing: xdpyinfo> 
           OpenGL: renderer: SVGA3D; build: RELEASE; LLVM; v: 4.3 Mesa 23.1.2 
Audio:     Device-1: Ensoniq AudioPCI driver: ENS1371 
           Sound Server-1: ALSA v: k6.3.9 running: yes 
           Sound Server-2: PipeWire v: 0.3.71 running: yes 
Network:   Message: No device data found. 
           IF-ID-1: ens33 state: up speed: 1000 Mbps duplex: full mac: <filter> 
Drives:    Local Storage: total: 256 GiB used: 14.78 GiB (5.8%) 
           ID-1: /dev/nvme0n1 vendor: VMware model: Virtual NVMe Disk VMware NVME size: 256 GiB 
Partition: ID-1: / size: 250.42 GiB used: 14.68 GiB (5.9%) fs: ext4 dev: /dev/nvme0n1p2 
           ID-2: /boot size: 511 MiB used: 98.8 MiB (19.3%) fs: vfat dev: /dev/nvme0n1p1 
Swap:      Alert: No swap data was found. 
Sensors:   Missing: Required tool sensors not installed. Check --recommends 
Info:      Processes: 315 Uptime: N/A Memory: 27.19 GiB used: 1.47 GiB (5.4%) Shell: Zsh inxi: 3.3.04 
```
```console
> glxinfo -B           
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: VMware, Inc. (0x15ad)
    Device: SVGA3D; build: RELEASE;  LLVM; (0x405)
    Version: 23.1.2
    Accelerated: no
    Video memory: 1MB
    Unified memory: no
    Preferred profile: core (0x1)
    Max core profile version: 4.3
    Max compat profile version: 4.3
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.1
OpenGL vendor string: VMware, Inc.
OpenGL renderer string: SVGA3D; build: RELEASE;  LLVM;
OpenGL core profile version string: 4.3 (Core Profile) Mesa 23.1.2
OpenGL core profile shading language version string: 4.30
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.3 (Compatibility Profile) Mesa 23.1.2
OpenGL shading language version string: 4.30
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.1 Mesa 23.1.2
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.10
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239598

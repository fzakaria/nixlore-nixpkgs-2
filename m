From: "CadeMichael" <CadeMichael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty (and other GPU accel Terms) lag and can't find drivers framework 12th gen
Date: Mon, 19 Jun 2023 08:35:21 +0000
Message-ID: <238535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238535
X-GitHub-Login: CadeMichael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
- terminals that use gpu acceleration cant use it and stall ie are very slow and buggy when typing / dragging etc..

### Steps To Reproduce
Steps to reproduce the behavior:
1. open kitty, wezterm, or allacrity

### Expected behavior
- GPU or hardware acceleration (Intel graphics) should be used by terminal to allow gpu accelerated terminals to be usable

### Additional context
Add any other context about the problem here.
- Hardware -> Intel 12th Gen framework
- I did a decent amount of research on the docs/ previous kitty issues and added the following to my configuration.nix 
  - I'm only including what I added relevant to hardware
  - none of the changes I made did anything (i tried installing mesa and mesa drivers with the current config but that didn't work either.

#### Configuration.nix

```nix
  # ---- Framework ----
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [
    # For Power consumption
    # https://kvark.github.io/linux/framework/2021/10/17/framework-nixos.html
    "mem_sleep_default=deep"
    # For Power consumption
    # https://community.frame.work/t/linux-battery-life-tuning/6665/156
    "nvme.noacpi=1"
    # Workaround iGPU hangs
    # https://discourse.nixos.org/t/intel-12th-gen-igpu-freezes/21768/4
    "i915.enable_psr=1"
    # added based on "https://nixos.wiki/wiki/Intel_Graphics"
    "i915.force_probe=46a6" 
  ];

  # This enables the brightness and airplane mode keys to work
  # https://community.frame.work/t/12th-gen-not-sending-xf86monbrightnessup-down/20605/11
  boot.blacklistedKernelModules = [ "hid-sensor-hub" ];
  # ------------------
...
  # Opengl/mesa
  nixpkgs.config.packageOverrides = pkgs: {
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };
  hardware.opengl.enable = true;
  hardware.opengl.extraPackages = with pkgs; [
    intel-media-driver # LIBVA_DRIVER_NAME=iHD
    vaapiIntel         # LIBVA_DRIVER_NAME=i965 (older, but works better with Firefox/Chromium)
    vaapiVdpau
    libvdpau-va-gl
  ];
  #------------
```

#### kitty output

```
ibGL: using driver i915 for 5
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cadel/.drirc: No such file or directory.
libGL: using driver i915 for 5
libGL: pci id for fd 5: 8086:46a6, driver iris
libGL: MESA-LOADER: dlopen(/run/opengl-driver/lib/dri/iris_dri.so)
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cadel/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cadel/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/cadel/.drirc: No such file or directory.
libGL: Using DRI2 for screen 0
```

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info
copying path '/nix/store/a4q5glbxrskhibmhn59yqjfcid1i0h1y-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 23.05 (Stoat), 23.05.1092.c7ff1b9b956`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(cadel): `"nixos, nixpkgs"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/home/cadel/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238535

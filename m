From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver doesn't support multiple GPU setups
Date: Thu, 31 Dec 2020 04:06:34 +0000
Message-ID: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem

The current NixOS xserver module generates `Device` and `Screen` sections for each driver listed in `services.xserver.videoDrivers`. While this works fine for detecting which driver to use for single-GPU setups, it's completely incompatible with multi-GPU setups.

e.g:
Input: `services.xserver.videoDrivers = [ "nvidia" "amdgpu" ];`

Resulting X config:
```
Section "ServerLayout"
  Identifier "Layout[all]"

  # Reference the Screen sections for each driver.  This will
  # cause the X server to try each in turn.
  Screen "Screen-nvidia[0]"
  Screen "Screen-amdgpu[0]"
EndSection

# For each supported driver, add a "Device" and "Screen"
# section.

Section "Device"
  Identifier "Device-nvidia[0]"
  Driver "nvidia"
EndSection

Section "Screen"
  Identifier "Screen-nvidia[0]"
  Device "Device-nvidia[0]"
EndSection

Section "Device"
  Identifier "Device-amdgpu[0]"
  Driver "amdgpu"
EndSection

Section "Screen"
  Identifier "Screen-amdgpu[0]"
  Device "Device-amdgpu[0]"
EndSection
```

This also has the unintended side-effect of picking up the first GPU that matches the "Driver" directive (most likely dependent on PCI enumeration order).

While I can't speak for everyone, I personally configure my monitor layout through the Xorg config (other solutions include RandR scripts):
```nix
{
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    screenSection = ''
      Option "nvidiaXineramaInfoOrder" "DP-4"
      Option "metamodes" "DP-4: nvidia-auto-detect, DP-2: nvidia-auto-detect"
    '';
  };
}
```

However, this doesn't work for multi-GPU configurations because `screenSection` is injected into all `Screen` sections.
Currently, the only way to fix this is to write the entire config by hand, bypassing most of the xserver options:
```nix
{
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    config = lib.mkForce ''
      # X config here
    '';
  };
}
```

## The solution

In order to address this issue, major refactoring of the xserver module would be required. However, I don't think it's a good idea since a lot of options would get deprecated and/or break backwards compatibility. Perhaps a better idea would be to deprecate `services.xserver` and move the Xorg configuration to a different module? (this ties into #53394, #94799 and [discourse#8051](https://discourse.nixos.org/t/moving-services-xserver-displaymanager-to-services-displaymanager/8051))
The only GPU I have is an NVIDIA one so I can't compare configuration differences. Personally, I don't think it's possible to come up with a good driver-agnostic solution.
Perhaps moving the monitor configuration to vendor-specific namespaces would be a better idea? e.g:
```nix
{
  # this is just a random suggestion; there's probably a more appropriate namespace for this
  services.graphics.nvidia-x11 = {
    enable = true;
    devices = {
      gpu0 = {
        # the gpu id can be found using `nvidia-settings -q gpus`
        gpuId = "GPU-eb1363bc-1951-8e58-1103-03e2a08a3dec.GPU-0";
        busId = "PCI:1:0:0";
        primary = true;
      };
      gpu1 = {
        gpuId = "GPU-70ca8357-d891-40eb-8c90-da3abb2522e0.GPU-0";
        busId = "PCI:2:0:0";
      };
    };
    monitors = [
      {
        device = "gpu0";
        port = "DP-2";
        width = 3440;
        height = 1440;
        offsetX = 1440;
        offsetY = 560;
        refreshRate = 120;
        primary = true;
      }
      {
        device = "gpu1";
        port = "DP-4";
        width = 1440;
        height = 2560;
        refreshRate = 120;
        attributes = {
          Rotation = "right";
        };
      }
    ];
  };
}
```

would generate something like this:
```
# This is not a working example. It's missing some things like the ServerLayout section
Section "Device"
  Identifier "Device-gpu0"
  Driver "nvidia"
  BusID "PCI:1:0:0"
EndSection

Section "Device"
  Identifier "Device-gpu1"
  Driver "nvidia"
  BusID "PCI:2:0:0"
EndSection

Section "Screen"
  Identifier "Screen0"

  # This is decided by which device has `primary = true`
  # (I have no idea what this does when combined with the metamodes directive below)
  Device "Device-gpu0"

  # This is decided by which monitor has `primary = true`
  Option "nvidiaXineramaInfoOrder" "GPU-eb1363bc-1951-8e58-1103-03e2a08a3dec.GPU-0.DP-2"

  # Apparently you can list displays from different GPUs in the same metamodes directive? See https://collaboradev.com/2016/09/30/arch-linux-hydra-build/
  Option "metamodes" "GPU-eb1363bc-1951-8e58-1103-03e2a08a3dec.GPU-0.DP-2: 3440x1440_120 +1440+560, GPU-70ca8357-d891-40eb-8c90-da3abb2522e0.GPU-0.DP-4: 1440x2560_120 +0+0 {Rotation=right}"
EndSection
```

This is all untested as I don't own a second NVIDIA GPU. This topic came up on IRC (@KarlJoad)

Other related issues: #96999 #75007

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108018

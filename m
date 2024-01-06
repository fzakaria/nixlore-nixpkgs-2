From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Sat, 06 Jan 2024 23:28:00 +0000
Message-ID: <200467.c1879874662@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1879874662
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added everything to my configs, despite this I still have no support with `blender-hip`  with my RX 6800

amd-gpu.nix
```
{
  config,
  pkgs,
  ...
}: {
  # TODO: Figure out how to add pro drivers as well
  boot.initrd.kernelModules = ["amdgpu"];
  services.xserver.videoDrivers = ["amdgpu"];

  hardware.opengl.extraPackages = with pkgs; [
    rocmPackages.clr.icd
    rocm-opencl-icd
    rocm-opencl-runtime
    amdvlk
  ];

  hardware.opengl.extraPackages32 = with pkgs; [
    driversi686Linux.amdvlk
  ];

  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];

  hardware.opengl.driSupport = true;
  hardware.opengl.driSupport32Bit = true;

  environment.systemPackages = [
    pkgs.rocmPackages.rocm-smi
    pkgs.rocmPackages.rocminfo
  ];
}
```
unconfigured.nix
```
{
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    # ...
    blender-hip
     # ...
  ];
}
```
![image](https://github.com/NixOS/nixpkgs/assets/45698918/d5c000e6-989e-4263-9dc0-9fffbd18eee9)

Running it in the terminal seems to reveal this:
```
HIP hipInit: Invalid device
```

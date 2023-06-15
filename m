From: "LiquidZulu" <LiquidZulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 13:53:38 +0000
Message-ID: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938
X-GitHub-Login: LiquidZulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon trying to launch `kitty` after updating my NixOS I get the following error:
```
libGL error: MESA-LOADER: failed to open nouveau: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/5zzbdhg945bafahn0x9xwsx8rm1f615d-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: nouveau
libGL error: MESA-LOADER: failed to open nouveau: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/5zzbdhg945bafahn0x9xwsx8rm1f615d-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: nouveau
libGL error: MESA-LOADER: failed to open swrast: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/5zzbdhg945bafahn0x9xwsx8rm1f615d-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
[166 14:28:31.404933] [glfw error 65543]: GLX: Failed to create context: GLXBadFBConfig
[166 14:28:31.404961] Failed to create GLFW temp window! This usually happens because of old/broken OpenGL drivers. kitty requires working OpenGL 3.3 drivers.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a working kitty on 22.11
2. Update to 23.05
3. Try to start kitty

### Expected behavior
kitty launching without issue.

### Additional context

#### NixGL
The above error is indicating that OpenGL is out of date, or perhaps there is some mismatch which occurred when switching channels. Elsewhere ([reddit thread](https://www.reddit.com/r/NixOS/comments/ip1w1y/comment/g63lcv6/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button), [github issue](https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1504384214)), [NixGL](https://github.com/guibou/nixGL) has been suggested as a solution, and seemingly works for some people. However, NixGL seems to be designed specifically to solve a similar issue which appears when using Nix on non-NixOS, which is not applicable to my case.

#### Nouveau drivers
Also mentioned as a potential solution ([here](https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1003784682) and [here](https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1041058462)) is to use nouveau drivers, but this did not work for me, I changed the below configuration:
```
{ config, lib, pkgs, ... }:

{
  # See https://nixos.wiki/wiki/Nvidia
  services.xserver.videoDrivers = [
    "nvidia" # https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1003784682
  ];
  hardware.opengl.enable = true;

  # Optionally, you may need to select the appropriate driver version for your specific GPU.
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;

  # nvidia-drm.modeset=1 is required for some wayland compositors, e.g. sway
  hardware.nvidia.modesetting.enable = true;
}
```

to use `services.xserver.videoDrivers = [ "nouveau" ];` to no avail

#### I don't know how to run glxinfo
[This comment](https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-590350424) asks OP to run `nix run nixpkgs.glxinfo -c glxinfo | grep OpenGL` to diagnose what looks to be a similar problem, but when I try this I get `error: unrecognised flag '-c'`.

#### Alacritty is also broken
I am getting the same error when I try to start alacritty (through `nix-shell -p alacritty`)

### Notify maintainers

@tex @rvolosatovs @Luflosi @adamcstephens 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.05 (Stoat), 23.05.20230614.ddf4688`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-22.11"`
 - channels(liquidzulu): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237938

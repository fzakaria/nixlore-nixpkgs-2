From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Vaapi video decode not working on nvidia beta drivers 525.53 works on 520 stable
Date: Wed, 30 Nov 2022 03:09:01 +0000
Message-ID: <203705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203705
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nvidia video decode is not working on the beta drivers. It works on stable

### Steps To Reproduce
Steps to reproduce the behavior:
1. install latest nvidia and run vainfo note codecs show up
2. install beta nvidia and run vainfo note no codecs show up
3. ...

### Expected behavior
Expected behavior is for the video codecs to show and vaapi to work with the nvidia vaapi driver

### Screenshots
``` console for vainfo:
[jrgiacone@nixos:~]$ nix-shell -p libva-utils --run vainfo
libva info: VA-API version 1.15.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
```
When on the 520 drivers all codecs are shown and video decode is working

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Kiskae 

### Metadata
Please run `` and paste the result.

```console
jrgiacone@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info
copying path '/nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221127.a115bb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(jrgiacone): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Here is my nvidia module:
```
{ config, pkgs, ... }:
  {
      services.xserver.videoDrivers = [ "nvidia" ];
      hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta;
      hardware.opengl.enable = true;
      hardware.nvidia.modesetting.enable = true;
      #hardware.nvidia.open = true;
      #hardware.nvidia.powerManagement.enable = true;
      boot.kernelModules = ["nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm"];
      environment.systemPackages = [
        pkgs.nvidia-vaapi-driver
      ];
  }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203705

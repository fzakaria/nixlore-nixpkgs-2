From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 13:50:05 +0000
Message-ID: <225160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

this is a continuation of #212799 .

with this i can get the camera working on my lenovo x1 carbon gen10.

there are a lot of pieces required here and a lot of details.

I'll try my best to describe my findings here:

### kernel + ipu6-drivers

- currently `ipu6-drivers` needs the kernel-patches located [here](https://github.com/intel/ipu6-drivers/tree/master/patch).
- with the patches applied i can get the camera and the privacy led to work
- there is a [PR](https://github.com/intel/ipu6-drivers/pull/84) pending, that aims to get `ipu6-drivers` to work without those patches on kernels `>=6.1.7`
- i included that PR as a patch here to not require the kernel-patches, and it works
- without the the patch `int3472-support-independent-clock-and-LED-gpios` the privacy LED doesnt work tho.

### ipu6-camera-bin

- i updated to the latest release
- i added `autoPatchelfHook` to get them to work

### ipu6-camera-hal

- update to latest release

### icamerasrc

- updated to latest release
- `icamerasrc` can be either build for `ipu6` or `ipu6ep`, thus i exposed one package for each

### v4l2loopback

- ubuntu uses `v4l2loopback` and `v4l2-relayd`to make the camera available
- ubuntu uses a self-maintained fork of `v4l2loopback` with custom patches applied that are required for `v4l2-relayd` to work
- those patches are contained in upstream `v4l2loopback` by now tho
- there is currently a bug in upstream `v4l2loopback`, for which i included a patch here

### v4l2-relayd

- `v4l2-relayd` is currently not compatible with `v4l2loopback`-upstream. i have included a patch to fix that.
- `v4l2-relayd` uses `icamerasrc` and `v4l2loopback` to expose the camera
- `v4l2-relayd` provides a systemd-service which uses a `gstreamer`-pipeline to convert the video and expose it
- i added two packages one for `ipu6` and for `ipu6ep`
- maybe this should go into a nixos-module?
- the video-format coming from the camera has been hardcoded to `NV12` which is required for mine to work. this might have to be configurable via a module

### some more details.

- you can test if this works with `v4l2:///dev/video0`
- you can test if this works in the browser [here](https://webrtc.github.io/samples/src/content/getusermedia/gum/
)
- the camera currently only works in `chromium`-based browsers
- the camera does not work in `firefox` as `firefox` doesnt support `NV12` currently. this could be solved with the `gstreamer`-pipeline configuration passed to `v4l2-relayd`. but i couldnt get that to work yet

### working configuration
```nix
{ config, pkgs, lib, ... }:
{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    extraModulePackages = with config.boot.kernelPackages; [
      ipu6-drivers
      v4l2loopback
    ];
    kernelModules = [
      "v4l2loopback"
    ];
    extraModprobeConfig = ''
      options v4l2loopback exclusive_caps=1 card_label="Intel MIPI Camera"
    '';
  };

  hardware.firmware = with pkgs; [
    ipu6ep-camera-bin
  ];

  systemd.packages = with pkgs; [
    v4l2-relayd-ipu6ep
  ];

  systemd.services.v4l2-relayd = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="intel-ipu6-psys", MODE="0660", GROUP="video"
  '';
}
```
cc @mweinelt

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225160
base-commit: dec41d4917b31f5b30e56d20004da9c6396cdb67

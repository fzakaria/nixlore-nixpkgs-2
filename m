From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Tue, 04 Jul 2023 18:34:25 +0000
Message-ID: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nvidia_x11` requires `pkgsi686Linux.nvidia-vaapi-driver` which won't build on ~~non 32bit linux systems~~ my `x86_64-linux` system. This causes issues for everyone who uses `nvidia_x11` and has `opengl.driSupport32Bit = true` because of [this](https://github.com/NixOS/nixpkgs/blob/6d6682772b62652b5019ffd7572cea1f39b72b20/nixos/modules/hardware/video/nvidia.nix#L395C45-L395C45) config in nixos which adds `pkgsi686Linux.nvidia-vaapi-driver` to `opengl.extraPackages32`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set nixos config:
```
hardware.opengl = {
  enable = true;
  driSupport32Bit = true;
};

services.xserver.videoDrivers = [ "nvidia" ];
```
2. run `nixos-rebuild switch`
3. Observe error from `pkgsi686Linux.nvidia-vaapi-driver` failing to build on `x86_64-linux`:
```
error: builder for '/nix/store/v1xf9w1prm0m2xbd9x15k5njln137fsg-nvidia-vaapi-driver-0.0.10.drv' failed with exit code 1;
       last 10 log lines:
       > Version: 1.1.1
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: nvidia-vaapi-driver
       > Project version: 0.1
       >
       > meson.build:1:0: ERROR: Executables created by c compiler gcc are not runnable.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/v1xf9w1prm0m2xbd9x15k5njln137fsg-nvidia-vaapi-driver-0.0.10.drv'.
```
### Expected behavior
Expect nixos config to build without failures.

### Additional context
A workaround for this can be made by overriding the `extraPackages32` attribute to remove `pkgsi686Linux.nvidia-vaapi-driver` from the list:
```nix
hardware.opengl.extraPackages32 = pkgs.lib.mkForce [ pkgs.linuxPackages_latest.nvidia_x11.lib32 ];
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 23.11 (Tapir), 23.11.20230701.645ff62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(skykanin): `""`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241539

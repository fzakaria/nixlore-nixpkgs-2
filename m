From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaapi failure for amdgpu
Date: Thu, 16 Mar 2023 20:17:53 +0000
Message-ID: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to configure hardware video acceleration for my AMD GPU (Radeon 5700XT). Desktop is running `swaywm`.

```
❯ nix-shell -p libva-utils --run vainfo
libva info: VA-API version 1.16.0
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva error: /run/opengl-driver/lib/dri/radeonsi_drv_video.so has no function __vaDriverInit_1_0
libva info: Trying to open /usr/lib/dri/radeonsi_drv_video.so
libva info: Trying to open /usr/lib32/dri/radeonsi_drv_video.so
libva info: Trying to open /usr/lib/x86_64-linux-gnu/dri/radeonsi_drv_video.so
libva info: Trying to open /usr/lib/i386-linux-gnu/dri/radeonsi_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```

In my config, I have (in various places!)...

```
hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;

    extraPackages = with pkgs; [
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

# ...

boot = {
  initrd = {
      kernelModules = [ "amdgpu" "dm-snapshot" ];
  };
}
```
### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.6, NixOS, 23.05 (Stoat), 23.05.20230315.126f49a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221535

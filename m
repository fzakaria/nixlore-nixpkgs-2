From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv regression: vaapi hwdec disabled with vo=gpu|gpu-next
Date: Thu, 08 Dec 2022 14:40:28 +0000
Message-ID: <205139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205139
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recent builds of mpv are unable to use vaapi hwdec with vo set to gpu or gpu-next under Wayland. I suspect that some build options are behave differently with the meson build.

Maybe (some of?) the following build options need to be enabled?
```
option('egl-wayland', type: 'feature', value: 'auto', description: 'OpenGL Wayland Backend')

option('vaapi-wayland', type: 'feature', value: 'auto', description: 'VAAPI (Wayland support)')

option('wayland', type: 'feature', value: 'auto', description: 'Wayland')

option('drm', type: 'feature', value: 'auto', description: 'DRM')

option('egl-drm', type: 'feature', value: 'auto', description: 'OpenGL DRM EGL Backend')

option('vaapi-drm', type: 'feature', value: 'auto', description: 'VAAPI (DRM/EGL support)')
```

### Steps To Reproduce
Steps to reproduce the behavior:
1.  mpv --hwdec=vaapi --vo=gpu  /path/to/video --msg-level=all=trace
2. Observe logs:
```
[vo/gpu/vulkan]   vaapi
[vo/gpu/vulkan]   vaapi_moco
[vo/gpu/vulkan]   vaapi_idct
[vd] Looking at hwdec h264-vaapi...
[vo/gpu] Loading hwdec drivers for format: 'vaapi'
[vo/gpu] Loading hwdec driver 'vaapi'
[vo/gpu/vaapi] libplacebo dmabuf interop requires support for PL_HANDLE_DMA_BUF import.
[vo/gpu/vaapi] VAAPI hwdec only works with OpenGL or Vulkan backends.
...

VO: [gpu] 1920x1080 yuv420p
```

### Expected behavior
mpv using vaapi hw decoding in order to reduce power usage and cpu occupancy. It should manifest with the following output:
```
VO: [gpu] 1920x1080 vaapi[nv12]
```


### Notify maintainers
@SuperSandro2000 @adisbladis @AndersonTorres @Atemu 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 23.05 (Stoat), 23.05pre432338.6e51c97f1c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(scaroo): `"nixpkgs"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205139

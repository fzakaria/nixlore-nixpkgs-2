From: "rkitover" <rkitover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia driver fails to build on unstable
Date: Tue, 13 Jul 2021 20:55:38 +0000
Message-ID: <130130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130130
X-GitHub-Login: rkitover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Compile errors building nvidia driver:
```
build/kernel/nvidia-drm/nvidia-drm-crtc.c:311:23: error: initialization of 'int (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'int (*)(struct drm_plane *, struct drm_plane_state *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
  311 |     .atomic_check   = nv_drm_plane_atomic_check,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:311:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_check')
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:312:23: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_plane_state *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
  312 |     .atomic_update  = nv_drm_plane_atomic_update,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:312:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_update')
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:313:23: error: initialization of 'void (*)(struct drm_plane *, struct drm_atomic_state *)' from incompatible pointer type 'void (*)(struct drm_plane *, struct drm_plane_state *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
  313 |     .atomic_disable = nv_drm_plane_atomic_disable,
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/kernel/nvidia-drm/nvidia-drm-crtc.c:313:23: note: (near initialization for 'nv_plane_helper_funcs.atomic_disable')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/9cgnnbzg5phn5z3k3m9jzf6713n51azk-linux-5.13.1-dev/lib/modules/5.13.1/source/scripts/Makefile.build:272: /build/kernel/nvidia-drm/nvidia-drm-crtc.o] Error 1
make[3]: *** Waiting for unfinished jobs....
```
**To Reproduce**
Steps to reproduce the behavior:
1. update unstable

**Additional context**
This may be related to the gcc update.

**Notify maintainers**

@baracoder @abbradar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.11, NixOS, 21.11pre297098.7e567a3d092 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre301576.d8f8f31af9d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130130

From: "nklsfrt" <nklsfrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia drivers with linuxPackages_latest
Date: Mon, 13 Mar 2023 18:31:52 +0000
Message-ID: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035
X-GitHub-Login: nklsfrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

- `services.xserver.videoDrivers = ["nvidia"];`
- `boot.kernelPackages = pkgs.linuxPackages_latest;`
- rebuild the system

### Build log

```
error: builder for '/nix/store/l7ivlpnjrn0rwancq8ax9nsdyyqys5j2-nvidia-x11-520.56.06-6.2.3.drv' failed with exit code 2;
       last 10 log lines:
       >       |                                ^~~~~~~~~~~~~~~~~~
       > /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-crtc.c: In function 'nv_drm_enumerate_crtcs_and_planes':
       > /build/NVIDIA-Linux-x86_64-520.56.06/kernel/nvidia-drm/nvidia-drm-crtc.c:1148:13: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
       >  1148 |             struct drm_plane *overlay_plane =
       >       |             ^~~~~~
       > make[2]: *** [/nix/store/5h14y0aza51bpdgd1nffy4xhzcgaa3vx-linux-6.2.3-dev/lib/modules/6.2.3/source/Makefile:2021: /build/NVIDIA-Linux-x86_64-520.56.06/kernel] Error 2
       > make[2]: Leaving directory '/nix/store/5h14y0aza51bpdgd1nffy4xhzcgaa3vx-linux-6.2.3-dev/lib/modules/6.2.3/build'
       > make[1]: *** [Makefile:242: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/5h14y0aza51bpdgd1nffy4xhzcgaa3vx-linux-6.2.3-dev/lib/modules/6.2.3/source'
       > make: *** [Makefile:82: modules] Error 2
       For full logs, run 'nix log /nix/store/l7ivlpnjrn0rwancq8ax9nsdyyqys5j2-nvidia-x11-520.56.06-6.2.3.drv'.
```
[Full log here.](https://gist.github.com/nklsfrt/c1cfbe428472234e39ab62343b68a8f2)

### Additional context

It built fine when `linuxPackages_latest` pointed to `6.1.13`.
There seems to be a regression somewhere between that and `6.2.3`.
I tried the stable and beta nvidia packages, both fail to build.
It does build with `boot.kernelPackages = pkgs.linuxPackages;`

This is with a flake configuration locked to:
`nixpkgs: github:NixOS/nixpkgs/5eb98948b66de29f899c7fe27ae112a47964baf8`

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.13, NixOS, 22.11 (Raccoon), 22.11.20230311.5eb9894`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221035

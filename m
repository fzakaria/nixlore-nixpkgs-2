From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wezterm fails to boot
Date: Sat, 23 Apr 2022 19:06:56 +0000
Message-ID: <169998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169998
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wezterm fails to boot

I bisected, and this is the commit that broke it for me `7433e080a66fbd1d73bfc33ac9b14259ee1f1a3e`.

### Steps To Reproduce
```
[mcgibbon@pn50:~/projects/nixpkgs]$ result/bin/wezterm
14:59:22.666  INFO   wezterm_mux_server_impl::local > setting up /run/user/1000/wezterm/gui-sock-200190
libEGL warning: MESA-LOADER: failed to open radeonsi: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /nix/store/kq5mfvarbjar95xahcf7kd5mfkc64qz3-glibc-2.33-78/lib/librt.so.1) (search paths /run/opengl-driver/lib/dri, suffix _dri)

libEGL warning: MESA-LOADER: failed to open swrast: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /nix/store/kq5mfvarbjar95xahcf7kd5mfkc64qz3-glibc-2.33-78/lib/librt.so.1) (search paths /run/opengl-driver/lib/dri, suffix _dri)

libEGL warning: MESA-LOADER: failed to open swrast: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /nix/store/kq5mfvarbjar95xahcf7kd5mfkc64qz3-glibc-2.33-78/lib/librt.so.1) (search paths /run/opengl-driver/lib/dri, suffix _dri)

14:59:22.699  ERROR  wezterm_gui::frontend          > Failed to create window: with_egl_lib failed: with_egl_lib(libEGL.so.1) failed: egl Initialize: NOT_INITIALIZED, libEGL.so: libEGL.so: cannot open shared object file: No such file or directory, with_egl_lib(libEGL.so.1) failed: egl Initialize: NOT_INITIALIZED, libEGL.so: libEGL.so: cannot open shared object file: No such file or directory
```
### Notify maintainers

cc @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.95, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-20.09.4404.a13824fe5e3"`
 - channels(mcgibbon): `"home-manager-20.09, nixpkgs-unstable-21.11pre325073.0920efc96dc"`
 - nixpkgs: `/nix/store/ffg8kny7szdc3qda1f3ixgk7xix29p16-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169998

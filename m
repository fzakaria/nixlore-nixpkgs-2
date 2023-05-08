From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onagre
Date: Mon, 08 May 2023 02:57:24 +0000
Message-ID: <230604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230604
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p onagre --run onagre`

### Build log
```
these 3 paths will be fetched (4.29 MiB download, 15.32 MiB unpacked):
  /nix/store/1ksy5354710dyaidw6l7s77plr8sn2x2-libpng-apng-1.6.39
  /nix/store/c0s9cv2xlz1hzichcp0cvrvc27z0c9v0-freetype-2.13.0
  /nix/store/c6484l9wbfkm03mq00mfn2hwk4zr35pc-onagre-1.0.0-alpha.0
copying path '/nix/store/1ksy5354710dyaidw6l7s77plr8sn2x2-libpng-apng-1.6.39' from 'https://cache.nixos.org'...
copying path '/nix/store/c0s9cv2xlz1hzichcp0cvrvc27z0c9v0-freetype-2.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c6484l9wbfkm03mq00mfn2hwk4zr35pc-onagre-1.0.0-alpha.0' from 'https://cache.nixos.org'...
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'Failed to initialize any backend! Wayland status: NoCompositorListening X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })', /build/cargo-vendor-dir/winit-0.26.1/src/platform_impl/linux/mod.rs:619:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

```
### Additional context

The GUI library used by [onagre](https://github.com/oknozor/onagre), [iced](https://github.com/iced-rs/iced), has library dependencies that are not readily available in NixOS. The package compiles but it panics at runtime.

Relevant issues that mention the problem
https://github.com/iced-rs/iced/issues/677
https://github.com/iced-rs/iced/issues/256
https://github.com/iced-rs/iced/issues/333

### Notify maintainers
@jfvillablanca

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05.20230506.897876e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230604

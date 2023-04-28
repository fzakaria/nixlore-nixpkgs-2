From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dwl
Date: Fri, 28 Apr 2023 09:30:49 +0000
Message-ID: <228706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228706
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *dwl*

Download DWL stable v0.4 version from github and try to compile via make from source ( not the nixos pkg) I get this linker error:
```
gcc dwl.o util.o `pkg-config --libs wlroots wayland-server xkbcommon libinput pixman-1 xcb xcb-icccm`   `pkg-config --cflags wlroots wayland-server xkbcommon libinput pixman-1 xcb xcb-icccm` -I. -DWLR_USE_UNSTABLE -D_POSIX_C_SOURCE=200809L -DVERSION=\"`git describe --tags --dirty 2>/dev/null || echo 0.4`\" -DXWAYLAND -pedantic -Wall -Wextra -Wdeclaration-after-statement -Wno-unused-parameter -Wno-sign-compare -Wshadow -Wunused-macros -Werror=strict-prototypes -Werror=implicit -Werror=return-type -Werror=incompatible-pointer-types -O1 -s -o dwl
/nix/store/9n9gjvzci75gp2sh1c4rh626dhizqynl-binutils-2.39/bin/ld: /nix/store/vxgpmmzidfy06mnlivq1pim4wsx7mphc-expat-2.5.0/lib/libexpat.so.1: referencia a `arc4random_buf@GLIBC_2.36' sin definir
```
### Additional context

I'm very new to nixos and don't understand very well how to build pkgs and install results into the nix store, as I use dwl and it's very  simple to compile and run locally from source I've decide to go this way for the pasts month and it worked, but since a few weeks I get this linker error:
```
'arc4random_buf@GLIBC_2.36' not defined
```
In order to make dwl compile I use this shell.nix:
```
{ pkgs ? import <nixpkgs> {}, unstable ? import <nixos-unstable> {} }:

with pkgs;
mkShell {
  # nativeBuildInputs is usually what you want -- tools you need to run
  buildInputs = [ makeWrapper pixman
                  xlibsWrapper xcbuild xcb-util-cursor xcbutilxrm xcb-imdkit
                  libxkbcommon xorg.xcbutilwm
                  xwayland unstable.wlroots_0_16
                  wayland wayland-utils wayland-scanner wayland-protocols
                  libinput xorg.libX11 xorg.libxcb libxkbcommon];

  nativeBuildInputs = [ pkg-config ];
}
```
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 22.11 (Raccoon), 22.11.3940.15b75800dce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
 - channels(acorbi): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228706

From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libfprint-2-tod1-vfs0090 won't build
Date: Sat, 14 Aug 2021 08:40:35 +0000
Message-ID: <133912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133912
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libfprint-2-tod1-vfs0090 package won't build with the latest unstable.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set the following configuration:

```nix
services = {
  fprintd = {
    enable = true;
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-vfs0090;
    };
  };
};
```

2. `nixos-rebuild switch`
3. Error:

```
error: builder for '/nix/store/sh9sjcbscxslgrv6n9kmn4a1hgvjqm7i-fprintd-1.92.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency gio-unix-2.0 found: YES 2.68.3
       > Run-time dependency gmodule-2.0 found: YES 2.68.3
       > Dependency libfprint-2 found: NO found 1.90.7+git20210222+tod1 but need: '>=1.92.0'
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency libfprint-2 found: NO
       >
       > meson.build:84:0: ERROR: Invalid version of dependency, need 'libfprint-2' ['>=1.92.0'] found '1.90.7+git20210222+tod1'.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/sh9sjcbscxslgrv6n9kmn4a1hgvjqm7i-fprintd-1.92.0.drv'.
error: 1 dependencies of derivation '/nix/store/ip9p79j7m84fkf3bx0kszn7vmpyr2wzm-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/26xc5g5q86z055mbx81d1jxanbga2n8r-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0gsa2pw48r4n6ix63i9hm4vndmv8smmr-nixos-system-muspus-21.11.20210812.4138cbd.drv' failed to build
```

### Expected behavior
Should build the package correctly to get a working fingerprint sensor on a ThinkPad T25.

### Notify maintainers

@abbradar @Elyhaka 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.9, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133912

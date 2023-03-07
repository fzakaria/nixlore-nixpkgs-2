From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.raspberryPi.hello (from aarch64-linux)
Date: Tue, 07 Mar 2023 16:24:09 +0000
Message-ID: <220008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220008
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

See also https://discourse.nixos.org/t/cross-compiling-hello-to-raspberrypi/26093

Steps to reproduce the behavior:
1. `nix build -f '<nixpkgs>' pkgsCross.raspberryPi.hello`

### Build log

https://gist.github.com/eliasnaur/b57b5c0337ba4fdf17271708db252b45

### Additional context

This is such as basic cross-compilation that I wonder whether something is wrong in my setup. However, the `exec format` errors are surprising, because I thought most packages were cross-compilation aware enough to not run host binaries on the build platform.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.97, NixOS, 22.11 (Raccoon), 22.11.20230306.47c0034`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(e): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220008

From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious messages when setting environment.usrbinenv to null
Date: Thu, 12 Oct 2023 10:29:30 +0000
Message-ID: <260658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260658
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If `environment.usrbinenv` is set to `null` in `configuration.nix`
```nix
environment.usrbinenv = null;
```
then `nixos-rebuild switch` prints
```
rmdir: failed to remove '/usr/bin': No such file or directory
rmdir: failed to remove '/usr': No such file or directory
Activation script snippet 'usrbinenv' failed (1)
```
This is because the current [logic](https://github.com/NixOS/nixpkgs/blob/ba0e049eb2ddf9fa3c6ae6f246c7332096dbc724/nixos/modules/system/activation/activation-script.nix#L261-L264)
```nix
      else ''
        rm -f /usr/bin/env
        rmdir --ignore-fail-on-non-empty /usr/bin /usr
      '';
```
ignores the non-existence of `/usr/bin/env` but does not check whether `/usr/bin` or `/usr` exist before the `rmdir`.

As `rmdir` does not have a `-f` flag it's a bit awkward, but I think just adding an idempotent `mkdir` should be ok.
```nix
      else ''
        rm -f /usr/bin/env
        mkdir -p /usr/bin
        rmdir --ignore-fail-on-non-empty /usr/bin /usr
      '';
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a `configuration.nix` like
```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running `nixos-help`).

{ config, lib, pkgs, modulesPath, ... }:
{
  ...
  environment.usrbinenv = null;
}
```
2. Run `nixos-rebuild switch`.

### Expected behavior
No errors printed to console.

### Notify maintainers

I'm not quite sure who to ping, maybe @roberth and @dasJ?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -I nixpkgs=flake:nixpkgs -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.11 (Tapir), 23.11.20231009.f99e5f0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `not found`
```
(I'm using a flake with nixpkgs pinned to f99e5f03cc0aa231ab5950a15ed02afec45ed51a)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260658

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datalad installation fails with error: boto-2.49.0 not supported for interpreter python3.10
Date: Mon, 05 Sep 2022 21:40:20 +0000
Message-ID: <189914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
installation of `datalad` from unstable fails with
`error: boto-2.49.0 not supported for interpreter python3.10`

### Steps To Reproduce
1. add to `configuration.nix`:
```
{ config, pkgs, ... }:
let unstable = import <unstable> {  };
in {
environment = {
    systemPackages = with pkgs; [
       unstable.datalad
       ...
```
2. running `sudo nixos-rebuild dry-run` gives
```
building the system configuration...
error: boto-2.49.0 not supported for interpreter python3.10
(use '--show-trace' to show detailed location information)
```
### Expected behavior
`datalad` should install without errors

### Notify maintainers
@renesat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.05 (Quokka), 22.05.2099.1e5d0fbd82f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189914

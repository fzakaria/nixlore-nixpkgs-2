From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QEMU VM broken if hostname contains a hyphen
Date: Fri, 08 Apr 2022 21:30:07 +0000
Message-ID: <167926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167926
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
QEMU VMs using the `nixos/modules/virtualisation/qemu-vm.nix` profile that have a `-` in their hostname were broken by #165583

### Steps To Reproduce
```nix
# ./demo-broken.nix
{ pkgs, lib, config, ... }:

{
    imports = [ <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix> ];
    networking.hostName = "demo-broken";
}
```
```bash
$ nix-build '<nixpkgs/nixos>' -A vm --arg configuration ./demo-broken.nix
...

$ ./result/bin/run-demo-broken-vm
qemu: could not open kernel file 'broken:-/nix/store/v0m14kksyvan47ff4w4rpbkqbhjpwnx5-nixos-system-demo-broken-22.05pre-git/kernel': No such file or directory
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(shug): `"nixos-19.09-19.09.2437.c4799f080ba, nixos-19.03-19.03.173691.34c7eb7545d"`
 - channels(root): `"nixos-21.11pre330171.92204897f3d"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167926

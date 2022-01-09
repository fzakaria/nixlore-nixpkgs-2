From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Sun, 09 Jan 2022 17:10:29 +0000
Message-ID: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building a sd-image for the raspberry-pi 4 fails with
`modprobe: FATAL: Module sun4i-drm not found in directory /nix/store/azccsmgqmvhy8vmdr1f4rcpf1rbxvgx5-linux-5.10.52-1.20210805-modules/lib/modules/5.10.52`

### Steps To Reproduce
Steps to reproduce the behavior:
run `nix-build '<nixpkgs/nixos>' -A config.system.build.sdImage -I nixos-config=./minimal.nix  --argstr system aarch64-linux`

with `minimal.nix` being:
```
{ config, pkgs, lib, ... }:
{

 imports = [
   <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix>
 ];
  boot = {
    kernelPackages = pkgs.linuxPackages_rpi4;
  };
}
```
### Expected behavior
An image is being produced

### Additional context
[Seems like it is this issue](https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-968435872)

### Notify maintainers
@samueldr

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.15.11, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.5.1`
- channels(philipp): `""`
- channels(root): `"home-manager, nixos, nixos-hardware"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154163

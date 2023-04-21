From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proxmox-lxc: interface configuration through proxmox does not work
Date: Fri, 21 Apr 2023 09:26:02 +0000
Message-ID: <227416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227416
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using proxmox-lxc , I want to configure the interface through proxmox, but  this does not work

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure your nixos-lxc container as follows:
```
cat /etc/nixos/configuration.nix 
{ config, pkgs, modulesPath,  ... }:

{
  imports = [ 
        (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ];
  proxmoxLXC = {
    # manageNetwork = false;
    # privileged = false;
  };
  system.stateVersion = "23.05";

  environment.systemPackages = with pkgs; [
    vim
  ];  
  programs.vim.defaultEditor = true;
  # Auto update
  system.autoUpgrade.enable = true;
  # Auto delete old generations
  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 2d";
}
```
2. Set interface configuration through proxmox:
![grafik](https://user-images.githubusercontent.com/723199/233598206-b0bcb7b6-9f9d-4081-a3d2-3a3400e9d69d.png)

### Expected behavior
The nixos container uses the configuration supplied via proxmox. It doesn't:
```
ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: eth0@if146: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether be:37:6c:15:13:9f brd ff:ff:ff:ff:ff:ff link-netnsid 0
```
### Additional context
I am following the following guide:
https://nixos.wiki/wiki/Proxmox_Virtual_Environment

### Notify maintainers
@illustris

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
I needed to fake the network setup to get this running...
```console
[root@nixtplnew:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85-1-pve, NixOS, 23.05 (Stoat), 23.05pre475225.645bc49f34f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227416

From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxmox-lxc: interface configuration through proxmox does not work
Date: Sun, 23 Apr 2023 18:33:33 +0000
Message-ID: <227416.c1519127999@nixpkgs.nixlore.dev>
In-Reply-To: <227416@nixpkgs.nixlore.dev>
References: <227416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227416#issuecomment-1519127999
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configuration.nix`
```nix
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
`flake.nix`
```nix
{
        outputs = { nixpkgs, ... }: {
                nixosConfigurations.pve-lxc = nixpkgs.lib.nixosSystem {
                        system = "x86_64-linux";
                        modules = [
                                ./configuration.nix
                        ];
                };
        };
}
```
`flake metadata`
```
nix flake metadata
Resolved URL:  path:/dev/shm/pve-lxc
Locked URL:    path:/dev/shm/pve-lxc?lastModified=1682273858&narHash=sha256-wCD%2fhfyK8Qb6ZPQRQBIblJOpwy1vkIbO8kEtQNaXkYE=
Path:          /nix/store/ab8dkljpxw76qmafmfizlpf17k66x4rc-source
Last modified: 2023-04-23 23:47:38
Inputs:
└───nixpkgs: github:NixOS/nixpkgs/2362848adf8def2866fabbffc50462e929d7fffb
```
```bash
nix build .#nixosConfigurations.pve-lxc.config.system.build.tarball
rsync -vzh --progress ./result/tarball/nixos-system-x86_64-linux.tar.xz root@192.168.1.150:/var/lib/vz/template/cache/
```
![Screenshot from 2023-04-23 23-57-47](https://user-images.githubusercontent.com/3948275/233858283-9c179ded-1efb-47ca-8e07-069106db6944.png)

`ip`
```
$ ssh root@192.168.140.111
Last login: Sun Apr 23 18:27:19 2023 from 192.168.140.4

[root@test:~]# ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host
       valid_lft forever preferred_lft forever
2: eth0@if16: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether a2:e1:fb:0e:fb:f2 brd ff:ff:ff:ff:ff:ff link-netnsid 0
    inet 192.168.140.111/17 brd 192.168.255.255 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::a0e1:fbff:fe0e:fbf2/64 scope link
       valid_lft forever preferred_lft forever
```
`LXC config`
```
# cat /etc/pve/lxc/122.conf
arch: amd64
cores: 1
features: nesting=1
hostname: test
memory: 1024
net0: name=eth0,bridge=vmbr0,firewall=1,gw=192.168.128.1,hwaddr=A2:E1:FB:0E:FB:F2,ip=192.168.140.111/17,ip6=dhcp,type=veth
ostype: nixos
rootfs: biggus_diskus:122/vm-122-disk-0.raw,size=8G
swap: 0
unprivileged: 1
```
You might be on an older version of proxmox, without support for NixOS.

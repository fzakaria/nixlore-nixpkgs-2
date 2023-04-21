From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxmox-lxc: interface configuration through proxmox does not work
Date: Fri, 21 Apr 2023 09:55:21 +0000
Message-ID: <227416.c1517579627@nixpkgs.nixlore.dev>
In-Reply-To: <227416@nixpkgs.nixlore.dev>
References: <227416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227416#issuecomment-1517579627
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible fix: Switch the os-type from unmanaged to managed:

```
 cat 120.conf 
#nixos-template
arch: amd64
cmode: console
features: nesting=1
hostname: nixtplnew
memory: 512
net0: name=eth0,bridge=vmbr0,gw=192.168.2.1,hwaddr=BE:37:6C:15:13:9F,ip=192.168.2.251/24,ip6=dhcp,type=veth
ostype: managed
parent: lxc
rootfs: local-zfs-nvme:subvol-120-disk-0,size=8G
swap: 512
unprivileged: 1
lxc.init.cmd: /sbin/init

[lxc]
arch: amd64
cmode: console
features: nesting=1
hostname: nixtplnew
memory: 512
net0: name=eth0,bridge=vmbr0,hwaddr=BE:37:6C:15:13:9F,ip=dhcp,ip6=dhcp,type=veth
ostype: unmanaged
rootfs: local-zfs-nvme:subvol-120-disk-0,size=8G
snaptime: 1682066845
swap: 512
unprivileged: 1
lxc.init.cmd: /sbin/init
```

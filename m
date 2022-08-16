From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-webdavd: init
Date: Tue, 16 Aug 2022 08:10:49 +0000
Message-ID: <186536.c1216292373@nixpkgs.nixlore.dev>
In-Reply-To: <186536@nixpkgs.nixlore.dev>
References: <186536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186536#issuecomment-1216292373
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`test.nix`
```nix
{ config, lib, pkgs, ... }:
{
  services.sshd.enable = true;
  services.nginx.enable = true;
 
  networking.firewall.allowedTCPPorts = [ 80 ];
 
  users.users.root.password = "nixos";
  services.openssh.permitRootLogin = lib.mkDefault "yes";
  services.getty.autologinUser = lib.mkDefault "root";
  services.spice-webdavd.enable = true;
}

```
```
$ NIX_PATH=nixpkgs=. nixos-generate -f vm -c test.nix
$ /nix/store/j6als6b81f6bn07fgns3zcwbcagnp30m-nixos-vm/bin/run-nixos-vm -spice port=5900,addr=127.0.0.1,disable-ticketing -device virtio-serial -chardev spicevmc,id=spicechannel0,debug=0,name=vdagent -device virtserialport,chardev=spicechannel0,name=com.redhat.spice.0 -device virtserialport,chardev=charchannel1,id=channel1,name=org.spice-space.webdav.0 -chardev spiceport,name=org.spice-space.webdav.0,id=charchannel1
(running, popped different shell)
$ remote-viewer --spice-shared-dir=/home/ckie spice://127.0.0.1:5900
(inside vm)
```
![VM screenshot where `mount` times out](https://user-images.githubusercontent.com/25263210/184826944-b99706e8-a0d2-47ab-a8ec-e335e00ae2dc.png)

I tried poking it with netcat and talking HTTP but it didn't respond.

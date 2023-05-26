From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking change from 21.05 to 21.11: filesystem topology requirements
Date: Fri, 26 May 2023 18:35:05 +0000
Message-ID: <152615.c1564778852@nixpkgs.nixlore.dev>
In-Reply-To: <152615@nixpkgs.nixlore.dev>
References: <152615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152615#issuecomment-1564778852
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this working now. I'm using the following:

```nix
{ config, pkgs, ... }:
{
  ## Everything below is generated from nixos-in-place; modify with caution!
  boot.kernelParams = ["boot.shell_on_fail"];
  boot.loader.grub.device = "/dev/vda";
  boot.loader.grub.storePath = "/nixos/nix/store";
  boot.initrd.supportedFilesystems = [ "ext4" ];
  boot.initrd.postDeviceCommands = ''
    mkdir -p /mnt-root/old-root ;
    mount -t ext4 /dev/vda1 /mnt-root/old-root ;
  '';
  boot.initrd.postMountCommands = ''
    mount -t ext4 /dev/vda1 /old-root ;
  '';
  fileSystems = {
    "/" = {
      device = "/old-root/nixos";
      fsType = "none";
      "options" = [ "bind" ];
    };
  };
}
```

So, `/` still is a bind mount to `/nixos`. Then I manually mount in `/old-root` after that. Similar thing that was happening declaratively, but I can avoid that assertion. Thanks for the suggestion to use `postMountCommands`!

Still leaving this open, since it's an issue I think needs fixing.

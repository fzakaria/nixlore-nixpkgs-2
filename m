From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lumina.lumina: 1.6.1 -> 1.6.2
Date: Sat, 01 Jan 2022 13:31:40 +0000
Message-ID: <152363.c1003559925@nixpkgs.nixlore.dev>
In-Reply-To: <152363@nixpkgs.nixlore.dev>
References: <152363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152363#issuecomment-1003559925
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I test changes to desktop environments with a virtual machine.

1. First I need a local copy of the nixpkgs repository.
   ```console
   $ git clone https://github.com/NixOS/nixpkgs.git
   $ cd nixpkgs
   ```
2. Then I get a copy of the PR branch
   ```console
   $ git checkout -b romildo-upd.lumina master
   $ git pull https://github.com/romildo/nixpkgs.git upd.lumina
   ```
4. I also prepare a configuration file for a basic machine: `configuration-lumina.nix`
   ```nix
   { config, pkgs, ... }:

   {
     fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
       
     boot.loader.systemd-boot.enable = true;
     boot.loader.efi.canTouchEfiVariables = true;

     environment.systemPackages = with pkgs; [
       vim
     ];

     services.xserver.enable = true;
     services.xserver.displayManager.lightdm.enable = true;
     services.xserver.desktopManager.lumina.enable = true;

     users.extraUsers.guest = {
       isNormalUser = true;
       uid = 1100;
       initialPassword = "g";
       extraGroups = [ "wheel" ];
     };
   }
   ```
4. Then I build the system as a virtual machine:
   ```console
   $ nixos-rebuild build-vm --option sandbox true -I nixpkgs=. -I nixos-config=configuration-lumina.nix
   ```
5. And finally I run the virtual machine:
   ```console
   $ QEMU_OPTS="-m 1G,slots=3,maxmem=4G" result/bin/run-nixos-vm
   ```

From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sun, 28 Nov 2021 16:05:30 +0000
Message-ID: <147596.c981109965@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-981109965
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, you can start from the following vm.nix and adjust to your needs:
```
{ pkgs, lib, config, ... }:

{
  virtualisation.cores = 4;
  virtualisation.graphics = true;
  virtualisation.memorySize = 8192;

  virtualisation.qemu.options = [
    "-vga" "none"
    "-device" "virtio-gpu-gl-pci"
    "-display" "sdl,gl=on"
  ];

  nixos-shell.mounts = {
    mountHome = false;
    mountNixProfile = false;
  };

  boot.kernelPackages = pkgs.linuxPackages_xanmod;
  boot.kernelModules = [ "binder-linux" ];

  boot.extraModprobeConfig = ''
    options binder_linux devices=binder,hwbinder,vndbinder
  '';

  environment.systemPackages = with pkgs; [
    alacritty
    mesa-demos
    waydroid
  ];

  programs.sway.enable = true;

  virtualisation.waydroid.enable = true;
}
```

`waydroid show-full-ui` should work out of the box.

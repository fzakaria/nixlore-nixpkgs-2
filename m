From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 04:49:31 +0000
Message-ID: <125600.c855183098@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855183098
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using on my main computer, but to test this, I'm just using a simple nixos configuration with the qemu-vm output. I am uncommenting 1 of the two sections to test with the built in drivers or the out of tree ones.
```nix
{ modulesPath, ... }:

{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-graphical-plasma5.nix"
    "${modulesPath}/virtualisation/qemu-vm.nix"
  ];

  #boot.kernelPackages = pkgs.linuxPackages_5_4;

  #boot.kernelPatches = [
  #  {
  #    name = "anbox-options";
  #    patch = null;
  #    extraConfig = ''
  #      ASHMEM y
  #      ANDROID y
  #      ANDROID_BINDER_IPC y
  #      ANDROID_BINDERFS y
  #    '';
  #  }
  #];


  programs.adb.enable = true;

  virtualisation.anbox.enable = true;
  virtualisation.memorySize = 4000;
  virtualisation.cores = 2;
}

```

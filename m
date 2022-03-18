From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Fri, 18 Mar 2022 15:30:45 +0000
Message-ID: <108984.c1072523269@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1072523269
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to run NixOS VM on my macOS machine with M1. What's missing so far:
1. either QEMU 6.2 or virtfs doesn't work (see below)
2. we need to backport [commit](https://github.com/infinisil/nixpkgs/commit/4d244410ee0f3e3ece5494533217bbafbd95d9b3) by @Infinisil that allows to build VM script for macOS (it applies quite cleanly)
3. still missing ability to detect whether to use `kvm` or `hvf` in `nixos/lib/qemu-common.nix`

Here's what I'm trying to build:
`flake.nix`:
```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations = {
      qemu = nixpkgs-aarch.lib.nixosSystem {
        system = "aarch64-linux";
        modules = [
          (import ./qemu.nix { inherit nixpkgs; })
        ];
      };
    };
  };
}
```

`qemu.nix`:
```
{ nixpkgs }:
{ config, pkgs, lib, modulesPath, ... }:

{
  imports = [
    "${modulesPath}/virtualisation/qemu-vm.nix"
  ];

  system.stateVersion = "21.11";

  networking.useDHCP = false;
  networking.interfaces.eth0.useDHCP = true;

  services.getty.autologinUser = "test";
  users.users.test = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    hashedPassword = "$5$ZjxV1oXdKi61yoVw$iBoQwq3URyEeN56FZWEouw4G1UJM0eGQMLm54hmvd/8"; # "test"
  };
  security.sudo.wheelNeedsPassword = false;

  virtualisation = {
    qemu.pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    # These two disable 9p/virtfs entirely
    useNixStoreImage = true;
    sharedDirectories = lib.mkForce { };
    graphics = false;
  };
}
```
I build it like this:
* point `nixpkgs` input at a repo with cherry-picked `qemu.pkgs` [commit](https://github.com/infinisil/nixpkgs/commit/4d244410ee0f3e3ece5494533217bbafbd95d9b3)
* `nix build .#nixosConfigurations.qemu.config.system.build.vm`
* copy `result/bin/run-nixos-vm` and replace `-enable-kvm -machine virt,gic-version=host -cpu host` in qemu arguments with `-machine virt,accel=hvf,highmem=off -cpu cortex-a72`

I was trying this with previous version of `nixpkgs` with the `qemu.pkgs` patch, and it worked fine, I got autologin on console. After I've rebased that commit on top of latest `nixpkgs` master, I don't get any output on both text and graphical consoles, both with `useNixStoreImage` and `sharedDirectories` lines and without them.

I'll post both rebased `qemu.pkgs` commit and my example somewhere a bit later, and will keep trying.

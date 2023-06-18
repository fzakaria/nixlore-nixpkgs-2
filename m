From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: unusable
Date: Sun, 18 Jun 2023 18:53:10 +0000
Message-ID: <238204.c1596236423@nixpkgs.nixlore.dev>
In-Reply-To: <238204@nixpkgs.nixlore.dev>
References: <238204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238204#issuecomment-1596236423
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* What is `nix-shell-unstable`? I don't have that command.
* The error complains about a `nix-shell-master` command. I don't know that command. Where does it come from?
* You're on NixOS 22.11. There was a new release 23.05 two weeks ago, which you may (or may not) consider updating to.

Assuming `nix-shell-unstable` is an alias for a `nix-shell -I nixpkgs=channel:nixpkgs-unstable`, I created a VM with NixOS 22.11 and ran this nix-shell there. TBB ran fine.

configuration.nix for VM
```nix
{ config, pkgs, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>
  ];

  virtualisation.memorySize = 3072;
  virtualisation.diskSize = 6000;
  virtualisation.writableStore = true;
  virtualisation.writableStoreUseTmpfs = false;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.xserver.enable = true;

  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  users.users.alice = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      firefox
      tree
    ];
    initialPassword = "testpw";
  };

  system.stateVersion = "22.11";
}
```
Build and start the VM:
```console
$ nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=channel:nixos-22.11 -I nixos-config=./configuration.nix
$ ./result/bin/run-nixos-vm
```
In the VM login as `alice`/`testpw` and open a console, then run:
```console
[alice@nixos:~]$ nix-shell -I nixpkgs=channel:nixpkgs-unstable -p tor-browser-bundle-bin
[nix-shell:~]$ tor-browser
```
TBB started fine, connected to Tor and opened a webpage.

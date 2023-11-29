From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Wed, 29 Nov 2023 11:17:04 +0000
Message-ID: <243671.c1831700150@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1831700150
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with this configuration (host and guest fresh NixOS 23.05, `vbox-fix.nix` is the workaround module stated earlier).

configuration.nix
```nix
{
  imports = [
    ./hardware-configuration.nix
    ./vbox-fix.nix
  ];
  boot.loader.grub.enable = true;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.grub.device = "nodev";
  boot.loader.efi.canTouchEfiVariables = false;
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  users.users.alice.isNormalUser = true;
  system.stateVersion = "23.05";
}
```
Maybe my solution isn't compatible with your display manager something, or similar...

You might try this config and then gradually change it towards yours until it breaks.

Otherwise, I'm out of ideas.

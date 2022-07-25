From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Mon, 25 Jul 2022 14:10:00 +0000
Message-ID: <179582.c1194099848@nixpkgs.nixlore.dev>
In-Reply-To: <179582@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#issuecomment-1194099848
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@catap do you use Wayland? I tried this out for a Wayland setup using Parallels 17.1.4-51567 on an Intel Mac, encountered some issues.

I tried two configurations:

### 1. Wayland with gdm as the display manager:
```nix
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  hardware.parallels.enable = true;
  networking.useDHCP = false;
  networking.interfaces.enp0s5.useDHCP = true;

  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.autoLogin.enable = true;
    displayManager.autoLogin.user = "hgl";
  };
  programs.sway = {
    enable = true;
    extraSessionCommands = ''
      export WLR_NO_HARDWARE_CURSORS=1
    '';
  };

  users.mutableUsers = false;
  users.users.hgl = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPassword = "<password>";
  };

  system.stateVersion = "22.11";
}
```
With this config, the cursor is very sluggish, trailing behind my real mouse movement.

### 2. Wayland with greetd as the display manager:
```nix
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  hardware.parallels.enable = true;
  networking.useDHCP = false;
  networking.interfaces.enp0s5.useDHCP = true;

  services.greetd = {
    enable = true;
    settings = rec {
      initial_session = {
        command = "${pkgs.sway}/bin/sway";
        user = "hgl";
      };
      default_session = initial_session;
    };
  };
  programs.sway = {
    enable = true;
    extraSessionCommands = ''
      export WLR_NO_HARDWARE_CURSORS=1
    '';
  };

  users.mutableUsers = false;
  users.users.hgl = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    hashedPassword = "<password>";
  };

  system.stateVersion = "22.11";
}
```
With this config, whenever my cursor moves into the VM window, it disappears.

And in both cases, the clipboard is not shared between the host and guest.

Maybe I missed setting something?

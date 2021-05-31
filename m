From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of `pinentry` with "curses" flavour fails with due to missing `cairo-xlib` package
Date: Mon, 31 May 2021 14:04:50 +0000
Message-ID: <124753.c851513769@nixpkgs.nixlore.dev>
In-Reply-To: <124753@nixpkgs.nixlore.dev>
References: <124753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124753#issuecomment-851513769
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SCOTT-HAMILTON I'm not sure what to say. If you don't think you can reproduce, the best I can do is give up for the time being and move on. I have to admit I'm too new and unfamiliar with Nix to be able to find my own way around this (I don't understand why a build is attempted in the first place, since a substitution is available).

Just in case, I'm going to drop my `configuration.nix` here. If nothing strikes you, let's close the issue 😞

`/etc/nixos/configuration.nix`
```nix
{ lib, pkgs, config, modulesPath, ... }:

with lib;
let
  defaultUser = "acotten";
  syschdemd = import ./syschdemd.nix { inherit lib pkgs config defaultUser; };
in
{
  imports = [
    "${modulesPath}/profiles/minimal.nix"
  ];

  # WSL is closer to a container than anything else
  boot.isContainer = true;

  environment.etc.hosts.enable = false;
  environment.etc."resolv.conf".enable = false;

  networking.dhcpcd.enable = false;

  users.users.${defaultUser} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  users.users.root = {
    shell = "${syschdemd}/bin/syschdemd";
    # Otherwise WSL fails to login as root with "initgroups failed 5"
    extraGroups = [ "root" ];
  };

  security.sudo.wheelNeedsPassword = false;

  # Disable systemd units that don't make sense on WSL
  systemd.services."serial-getty@ttyS0".enable = false;
  systemd.services."serial-getty@hvc0".enable = false;
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@".enable = false;

  systemd.services.firewall.enable = false;
  systemd.services.systemd-resolved.enable = false;
  systemd.services.systemd-udevd.enable = false;

  # Don't allow emergency mode, because we don't have a console.
  systemd.enableEmergencyMode = false;

  # -- Customizations --

  documentation.enable = true;
  documentation.man.enable = true;

  programs.zsh = {
    enable = true;

    # Disable a few customizations injected by Nix.
    # Zsh is configured outside of Nix using the Zim configuration framework.
    setOptions = [];
    promptInit = "";
  };

  environment.shells = [ pkgs.zsh ];

  programs.gnupg.agent = {
    enable = true;
    pinentryFlavor = "curses";
  };

  users.extraUsers.acotten = {
    shell = pkgs.zsh;
    packages = [
      pkgs.vim
      pkgs.git
    ];
  };
}
```

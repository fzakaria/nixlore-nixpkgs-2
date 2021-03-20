From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-modules-bt breaks pulseaudio
Date: Sat, 20 Mar 2021 09:46:14 +0000
Message-ID: <116956.c803280877@nixpkgs.nixlore.dev>
In-Reply-To: <116956@nixpkgs.nixlore.dev>
References: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956#issuecomment-803280877
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't repro with the following:
```
{pkgs, ...}: {
  imports = [
    ];

  users.mutableUsers = false;
  services.getty.autologinUser = "root";
  users.users.root.initialPassword = "root";
  users.users.alice = {
    isNormalUser = true;
    initialPassword = "alice";
    };

  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
    displayManager.autoLogin = {
      enable = true;
      user = "alice";
      };  
    displayManager.defaultSession = "xfce";
    };

  sound.enable = true;
  services.blueman.enable = true;
  hardware.pulseaudio = {
    enable = true;
    extraModules = [ pkgs.pulseaudio-modules-bt ];
    package = pkgs.pulseaudioFull;
    extraConfig = "
      load-module module-switch-on-connect
      ";
    };

```
```
rm nixos.qcow2; nixos-rebuild build-vm -I nixpkgs=channel:nixos-unstable -I nixos-config=$(pwd)/configuration.nix |& tee log | grep "can be started" | grep -oE "/nix/store/.+" | bash
```
1. did I miss something?
2. which commit is your channel on? You can check with `nix eval "(with import <nixpkgs> {}; lib.version)"`
This should result in something like `"21.05pre275822.916ee862e87"`

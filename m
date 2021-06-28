From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Flashback Error while upgrading to 21.05
Date: Mon, 28 Jun 2021 20:28:21 +0000
Message-ID: <128548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128548
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to upgrade to 21.05 from 20.09 and I cannot build the system because of a gnome-flashback error.

The relevant part of my configuration.nix is the following:
```nix
{ config, lib, pkgs, ... }:
{
  services.gnome.gnome-keyring.enable = true;
  services.xserver = {
    enable = true;
    exportConfiguration = true; # export configuration to /etc/X11/xorg.conf
    layout = "us";
    xkbOptions = lib.mkDefault "eurosign:e, caps:swapescape, compose:ralt";
    desktopManager = {
      xterm.enable = false;
      gnome = {
        enable = true;
        flashback.customSessions = [
          {
            wmCommand = "${pkgs.i3-gaps}/bin/i3";
            wmLabel = "i3";
            wmName = "i3";
          }
        ];
      };
    };
    displayManager = {
      defaultSession = lib.mkDefault "gnome-flashback-i3"; # xfce+i3
      autoLogin = {
        enable = true;
        user = "tyrion";
      };
      gdm = {
        enable = true;
      };
    };
    windowManager.i3 = {
      enable = true;
      package = pkgs.i3-gaps;
      extraPackages = with pkgs; [
        arandr
        rofi
        dmenu
        i3status
        polybarFull
        i3lock-fancy
      ];
      extraSessionCommands = ''
        ${pkgs.xorg.xsetroot}/bin/xsetroot -solid black
      '';
    };
  };
  programs.seahorse.enable = true;
}
```

Here is the error I get:
```
gnome-flashback-i3.target> cp: cannot stat '/nix/store/gp9vdsykwybvpiay3syay1m97n3vv4ym-gnome-flashback-3.40.0/lib/systemd/user/gnome-session-x11@gnome-flashback-metacity.target': No such file or directory
error: --- Error --- build-remote
build of '/nix/store/wv1vaawm9cwrb6kpmhka55ms2s3hi8vr-gnome-flashback-i3.target.drv' on 'ssh://tyrion@***' failed: error: --- Error --- nix-daemon
builder for '/nix/store/wv1vaawm9cwrb6kpmhka55ms2s3hi8vr-gnome-flashback-i3.target.drv' failed with exit code 1; last 1 log lines:
  cp: cannot stat '/nix/store/gp9vdsykwybvpiay3syay1m97n3vv4ym-gnome-flashback-3.40.0/lib/systemd/user/gnome-session-x11@gnome-flashback-metacity.target': No such file or directory
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
builder for '/nix/store/wv1vaawm9cwrb6kpmhka55ms2s3hi8vr-gnome-flashback-i3.target.drv' failed with exit code 1
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/c11dgmyc3ah7cjqhnkani4rxyc8a4p1i-system-generators.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/hxb0zc1n0md59lw039202klanlsdmcj1-etc.drv' failed to build
```

Unfortunately, I am not sure how to provide more reproducible steps. I tried to understand what was the problem but couldn't do it quickly, so meanwhile I am opening this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128548

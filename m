From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sat, 30 Jan 2021 19:58:53 +0000
Message-ID: <108204.c770272228@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-770272228
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope that was in a nixos vm with full config:
```
{ config, pkgs, lib, ...}: {
  config = {
    users.users.root.initialPassword = "root";
    users.users.alice = {
      isNormalUser = true;
      initialPassword = "alice";
    };
    console = {
      font = "Lat2-Terminus16";
      keyMap = "fr";
    };
    programs.firejail = {
      enable = true;
      wrappedPackages = [
        pkgs.gimp
      ];
    };
    services.xserver = {
      enable = true;
      layout = "fr";
      xkbVariant = "oss";
      libinput = {
        enable = true;
        tapping = false;
      };
      xkbOptions = "caps:swapescape, compose:prsc";
      displayManager = {
        lightdm.enable = true;
        defaultSession = "xfce";
      };
      desktopManager = {
        xterm.enable = false;
        xfce = {
          enable = true;
        };
      };
    };
  };
}
```

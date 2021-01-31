From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sun, 31 Jan 2021 00:50:45 +0000
Message-ID: <108204.c770305664@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-770305664
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off thanks for introducing me to nixos vm's! Somehow I'd never noticed the build-vm subcommand before.

I still can't reproduce the circular wrapping though and made only the necessary changes so that I could use the keyboard:

```nix
{ config, pkgs, lib, ...}: {
  config = {
    users.users.root.initialPassword = "root";
    users.users.alice = {
      isNormalUser = true;
      initialPassword = "alice";
    };
    console = {
      font = "Lat2-Terminus16";
      # keyMap = "fr";
    };
    programs.firejail = {
      enable = true;
      wrappedPackages = [
        pkgs.gimp
      ];
    };
    services.xserver = {
      enable = true;
      # layout = "fr";
      # xkbVariant = "oss";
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

![image](https://user-images.githubusercontent.com/3280280/106371551-b53ba900-6333-11eb-9c38-48a66e99592f.png)

I don't know which environment variable is bothering firejail in this system but it doesn't seem to be caused by this patch.

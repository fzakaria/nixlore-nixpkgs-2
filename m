From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Sun, 31 Jan 2021 14:43:10 +0000
Message-ID: <108204.c770392883@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#issuecomment-770392883
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For full reproducibility:
on top of 03c4f7d7dff27a93a47d8b013ccb71e0b1223228 (your PR), and with this english keymap configuration:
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
      # xkbOptions = "caps:swapescape, compose:prsc";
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
then when in run ` nixos-rebuild build-vm -I nixpkgs=$(pwd) -I nixos-config=$(readlink -f vm.nix)` I get 
`/nix/store/him8q86pfk4yf5if00hjk1dqpkycs9nl-nixos-vm/bin/run-nixos-vm`
After removing `nixos.qcow2` i can still reproduce the issue.

![image](https://user-images.githubusercontent.com/12595971/106387598-5e38e100-63d2-11eb-8a77-8e466fc88ef1.png)


Can you check that you get the same store paths ? This should help you reproducing.

about the error message about environment variable size: I suppose firejail appends things to environment variable, so if it invokes itself, the environment variable size grows infinitely.

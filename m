From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.4 -> 1.0.6
Date: Wed, 04 Oct 2023 11:52:58 +0000
Message-ID: <258794.c1746719706@nixpkgs.nixlore.dev>
In-Reply-To: <258794@nixpkgs.nixlore.dev>
References: <258794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258794#issuecomment-1746719706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the modified file from @ciferkey  directly by adding it in my configuration.nix because without it i can't patch my game due to this bug : https://github.com/goatcorp/FFXIVQuickLauncher/issues/1385

I'm still quite new to nixos and that file doesn't work as is and i don't know how to adapt it to make it work in my computer, neither do i know how to use the forked repo as a nixpkgs source for my computer

The error :
```
sudo nixos-rebuild dry-build
building the system configuration...
error: anonymous function at /etc/nixos/xivlauncher.nix:1:1 called with unexpected argument 'config'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:519:8:

          518|       # works.
          519|     in f (args // extraArgs);
             |        ^
          520|
(use '--show-trace' to show detailed location information)
```
Snippet of my configuration.nix where i included the modified file from ciferkey:
```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:
let
    unstable = import <unstable> {config.allowUnfree = true;};
in {

  imports =
    [ # Include the results of the hardware scan.
       (fetchGit { url = "https://github.com/exaltia/shadow-nix"; ref = "8.0-patch-path"; rev = "9126f4f5ee7912666c3e4b92bfa7dbf7d0e536a6"; } + "/import/system.nix")
       # (fetchGit { url = "https://github.com/cornerman/shadow-nix"; ref = "refs/tags/v2.0.1"; } + "/import/system.nix")
      ./hardware-configuration.nix
      ./build-vm.nix
      ./xivlauncher.nix
    ];
```

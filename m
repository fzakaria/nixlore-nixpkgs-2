From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Mon, 24 May 2021 12:30:39 +0000
Message-ID: <123972.c847010334@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-847010334
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @samuelgrf I got confused on unstable part.
made the change but the same error
```sh
head -18 /etc/nixos/configuration.nix
# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ inputs, config, options, pkgs, lib, callPackage, ... }:

let
  unstable = import <unstable> {
    config.allowUnfree = true;
     overlays = [
      (_: prev: {
        prev.linuxPackagesFor = kernel:
          (prev.linuxPackagesFor kernel).extend (_: _: { ati_drivers_x11 = null; });
      })
    ];
  };
in
______________________________________________________________________________________________
sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: ati drivers are no longer supported by any kernel >=4.1
(use '--show-trace' to show detailed location information)
______________________________________________________________________________________________
nix-shell -p nix-info --run "nix-info -m"                                                         2409ms
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 20.09.4159.a7064e23973 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"home-manager-20.09, nixos-20.09.4169.ac60476ed94, unstable-21.05pre291486.900115a4f7f"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
______________________________________________________________________________________________
sudo cat /root/.nix-channels
https://github.com/rycee/home-manager/archive/release-20.09.tar.gz home-manager
https://nixos.org/channels/nixos-20.09 nixos
https://nixos.org/channels/nixos-unstable unstable
````

Note: IS the issue in any way related to unstable pointing to 21.05pre?

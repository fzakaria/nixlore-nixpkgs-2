From: "itsfarseen" <itsfarseen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Wed, 16 Mar 2022 07:08:47 +0000
Message-ID: <147786.c1068804835@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1068804835
X-GitHub-Login: itsfarseen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I ended up doing:
```nix
let
  nixpkgs-tars = "https://github.com/NixOS/nixpkgs/archive/";
  pr_asusctl_tar = fetchTarball "${nixpkgs-tars}a4a81b6f6c27e5a964faea25b7b5cbe611f98691.tar.gz";
in
  { config, lib, pkgs, ... }:

  {
    imports =
      [ # include the results of the hardware scan.
        ./hardware-configuration.nix
        "${pr_asusctl_tar}/nixos/modules/services/misc/asusctl.nix"
        "${pr_asusctl_tar}/nixos/modules/services/misc/supergfxctl.nix"
      ];

    nixpkgs.overlays = [
      (self: super: { 
        asusctl = pkgs.callpackage "${pr_asusctl_tar}/pkgs/tools/misc/asusctl/default.nix" {};
        supergfxctl = pkgs.callpackage "${pr_asusctl_tar}/pkgs/tools/misc/supergfxctl/default.nix" {};
      })
    ];
    
    environment.systemPackages = with pkgs; [
      # .. snip ..
      asusctl
    ];

    services.asusctl.enable = true;
   
    # .. snip .. 
  }
```

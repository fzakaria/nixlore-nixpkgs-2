From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 31 Oct 2023 13:30:48 +0000
Message-ID: <248972.c1787224527@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1787224527
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fricken amazing! Thanks

How do I use this without pivoting my entire system to your branch of nixpkgs?

I'm still new to nix. This is what I tried.

flake.nix
```nix
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-coolercontrol.url = "github:codifryed/nixpkgs/coolercontrol-0.17.0";
...
```

in my system config:
```nix
{
  inputs,
  config,
  pkgs,
  environment,
  ...
}: {
  imports = [
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    inputs.nixos-hardware.nixosModules.common-gpu-amd
    inputs.nixos-hardware.nixosModules.common-pc-ssd

    ./hardware-configuration.nix
    ../../common/core.nix
    (
      import "${inputs.nixpkgs-coolercontrol}/nixos/modules/programs/coolercontrol.nix" (
        {
          config = config;
          pkgs = inputs.nixpkgs-coolercontrol;
          lib =  inputs.nixpkgs-coolercontrol.lib;
        }
      )
    )
  ];
```
This looks absurdly complicated and it still doesn't work. The problem is that `coolercontrol.nix` needs at least the pkgs variable from it's own nixpkgs.
But still I get 
```
      error: attribute 'coolercontrol' missing

       at /nix/store/hrgdd7i21zacx7vjbqv40wknhhab7569-source/nixos/modules/programs/coolercontrol.nix:18:39:

           17|   config = lib.mkIf cfg.enable {
           18|     environment.systemPackages = with pkgs.coolercontrol; [
             |                                       ^
           19|       coolercontrol-gui

```

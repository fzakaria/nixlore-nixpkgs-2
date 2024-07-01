From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Mon, 01 Jul 2024 14:05:59 +0000
Message-ID: <244803.c2200248752@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-2200248752
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @anoadragon453, this looks like it works for me. For others struggling to get it to work:
1. Copy Andrew's dotfile into e.g. `/etc/nixos/immich.nix`. If you typically use a stable release, change `pkgs` to `pkgs_unstable` and add a line
```nix
{config, lib, pkgs_unstable, ...}:
let
  pkgs = pkgs_unstable;
in 
...
```
3. Add something like this to your `configuration.nix`
```nix
{ config, lib, pkgs, ... }: 
let
  unstable = import <nixos-unstable> {};
  pkgs_unstable = unstable.pkgs;
in {
  imports =   [
    (import /etc/nixos/immich.nix {inherit lib config pkgs_unstable; })
  ];

  services.immich = {
    enable = true;
    domain = "immich.your-domain.xyz";
    port = 8006;
    metricsPortServer = 8009;
    metricsPortMicroservices = 8010;
    storagePath = "/mnt/storage-box/immich";
    logLevel = "log";
  };
```
4. et voilà

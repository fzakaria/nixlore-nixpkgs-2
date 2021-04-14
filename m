From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Wed, 14 Apr 2021 20:38:14 +0000
Message-ID: <119367.c819816046@nixpkgs.nixlore.dev>
In-Reply-To: <119367@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#issuecomment-819816046
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

took a while ...

problem was the old spotify version in nixpkgs unstable (black screen bug).
tried to downgrade but that caused only more problems (glibc version mismatch)

with `spotify-adblock.so`, spotify seems to have a hard dependency on curl-gnutls.
with curl-openssl, it throws the fatal error `libcurl-gnutls.so.4: No such file or directory`

the `newScope` + `callPackage` pattern is based on [chromium](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/default.nix) and ungoogled-chromium

how to get this working with [spotify 1.1.55.498](https://github.com/NixOS/nixpkgs/pull/118055)
```nix
# /etc/nixos/configuration.nix
{ config, pkgs, lib, stdenv, ... }:
let
  base-config = {
    allowUnfree = true; # needed for spotify, ...
  };
  spotify-pkgs = import (fetchTarball
    https://github.com/NixOS/nixpkgs/archive/caeafab22e39f1e95fc9452ff190fa7bdf342579.tar.gz # 1.1.55.498
    #https://github.com/NixOS/nixpkgs/archive/bed08131cd29a85f19716d9351940bdc34834492.tar.gz # 1.1.46.916 2021-02-08 # black screen bug
    #https://github.com/NixOS/nixpkgs/archive/2c162d49cd5b979eb66ff1653aecaeaa01690fcc.tar.gz # 1.1.26.501 2020-11-09 # glibc version mismatch
    #https://github.com/NixOS/nixpkgs/archive/fcc8660d359d2c582b0b148739a72cec476cfef5.tar.gz # 1.1.10.546 2020-03-09
  ) { config = base-config; };
in
{
  imports = [ ./hardware-configuration.nix ];
  nixpkgs.config = base-config // {
    packageOverrides = pkgs: with pkgs; {
      inherit (spotify-pkgs) spotify;
      inherit (spotify-pkgs) spotify-unwrapped; # required by spotify-adblock
    };
  };
  nixpkgs.overlays = [ ( self: super: {
    spotify-adblock = pkgs.callPackage ./extra-pkgs/spotify/spotify-adblock.nix {};
  })];
  environment.systemPackages = with pkgs; [
    spotify-adblock
  ];
}
```
```
sudo mkdir -p /etc/nixos/extra-pkgs/spotify

sudo wget -O /etc/nixos/extra-pkgs/spotify/spotify-adblock.nix \
https://raw.githubusercontent.com/milahu/nixpkgs/patch-6/pkgs/applications/audio/spotify/spotify-adblock.nix

sudo nixos-rebuild switch

spotify-adblock
```

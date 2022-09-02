From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS with the Live CD to VirtualBox freezes
Date: Fri, 02 Sep 2022 15:08:33 +0000
Message-ID: <185422.c1235614360@nixpkgs.nixlore.dev>
In-Reply-To: <185422@nixpkgs.nixlore.dev>
References: <185422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185422#issuecomment-1235614360
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use a [custom ISO](https://nixos.wiki/wiki/Creating_a_NixOS_live_CD)?
```nix
# iso.nix
{ config, pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];
  # virtualbox guest additions
  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.guest.x11 = true;
  # compress faster
  isoImage.squashfsCompression = "gzip -Xcompression-level 1";
}
```

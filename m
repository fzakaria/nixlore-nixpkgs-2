From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-20.09] mesa bugfix releases
Date: Sat, 05 Dec 2020 08:55:02 +0000
Message-ID: <105936.c739149085@nixpkgs.nixlore.dev>
In-Reply-To: <105936@nixpkgs.nixlore.dev>
References: <105936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105936#issuecomment-739149085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK in principle, but I'd feel safer if a few people (with different GPUs) tried this on their 20.09 system before we merge it into `release-20.09`.  We had an unpleasant regression like this once.

It should be sufficient to test without a large rebuild.  In past I've been using config like this (adapted to current version):
```nix
{
  imports = [
    (let mkDrivers = pkgs: (pkgs.mesa.overrideAttrs (a_: rec {
          branch = "20.1";
          version = "${branch}.10";
          src = pkgs.fetchurl {
            urls = [
              "ftp://ftp.freedesktop.org/pub/mesa/mesa-${version}.tar.xz"
              "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
              "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
              "https://mesa.freedesktop.org/archive/mesa-${version}.tar.xz"
            ];
            sha256 = "17zfqvc3q2pxy2bjwg8zp5sqqjlsv4rpizdx9k5rzb5d22csdnxi";
          };
        })).drivers;
      #pkgs = import (builtins.fetchTarball https://github.com/nixos/nixpkgs/archive/nixos-20.03.tar.gz) {};
      in { /*pkgs,*/... }: {
        hardware.opengl = {
          package = mkDrivers pkgs;
          package32 = mkDrivers pkgs.pkgsi686Linux;
        };
      }
    )
  ];
}
```

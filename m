From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Thu, 23 Nov 2023 19:15:49 +0000
Message-ID: <156754.c1824836810@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-1824836810
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testing with:
```
$ cat ./iso.nix
{ config, lib, pkgs, ... }:

{
  imports = [
    ./nixos/modules/installer/cd-dvd/iso-image.nix
  ];

  isoImage.grubTheme = null;
}

[11:03:21] jon@jon-desktop /home/jon/projects/nixpkgs (fix-grubtheme)
$ NIXOS_CONFIG=$(realpath ./iso.nix) nix-build ./nixos -A config.system.build.isoImage
...
/nix/store/a29l5drlh3pi8ljq8h3j076n48r235kn-nixos.iso
[11:21:01] jon@jon-desktop /home/jon/projects/nixpkgs (fix-grubtheme)
```

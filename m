From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install from live cd media
Date: Sat, 05 Dec 2020 18:51:50 +0000
Message-ID: <105838.c739334158@nixpkgs.nixlore.dev>
In-Reply-To: <105838@nixpkgs.nixlore.dev>
References: <105838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105838#issuecomment-739334158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would create your own iso, following https://nixos.wiki/wiki/Creating_a_NixOS_live_CD:

iso-config.nix:
```
{config, pkgs, ...}:
{
  import = [
    <nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix>
  ];

  # Rest of your final configuration
  ....
}
```
then build the image with:
```
nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso-config.nix
```
that should create an iso image with all of your desired packages already on it

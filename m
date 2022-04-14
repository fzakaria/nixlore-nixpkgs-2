From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 14 Apr 2022 04:25:20 +0000
Message-ID: <161788.c1098696965@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1098696965
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build a new GNOME ISO after a rebase, but getting error
```bash
$ nix-build ./nixpkgs/nixos -A config.system.build.isoImage -I nixos-config=./nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix

error: attribute 'utils' missing

       at /home/victor/Downloads/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome.nix:459:9:

          458|         with pkgs.gnome;
          459|         lib.utils.removePackagesByName
             |         ^
          460|           ([
(use '--show-trace' to show detailed location information)

```
I think https://github.com/NixOS/nixpkgs/commit/28539842d8c2b4a41c7ab4b31da5eeae828dbe2f might be the culprit. Is there some other way I should be building the ISOs?

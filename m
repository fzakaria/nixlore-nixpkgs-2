From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build --flake` and `nixos-rebuild build --flake .` produce different results
Date: Sun, 25 Oct 2020 05:32:22 +0000
Message-ID: <101648.c716097508@nixpkgs.nixlore.dev>
In-Reply-To: <101648@nixpkgs.nixlore.dev>
References: <101648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101648#issuecomment-716097508
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, this is true, even when in `/etc/nixos` and we have `/etc/nixos/configuration.nix` (er, and `/etc/nixos/flake.nix`):

This is quite confusing

```
[root@t480:/etc/nixos]# nixos-rebuild build --flake

[root@t480:/etc/nixos]# nixos-rebuild build --flake .
building the system configuration...
warning: creating lock file '/etc/nixos/flake.lock'
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
flake 'path:/etc/nixos?narHash=sha256-BBj2KQEY0R6EzLBpvLdKMxlD7fs3brA8UBmBT8d2wrs=' does not provide attribute 'packages.x86_64-linux.nixosConfigurations."t480".config.system.build.toplevel'
, 'legacyPackages.x86_64-linux.nixosConfigurations."t480".config.system.build.toplevel' or 'nixosConfigurations."t480".config.system.build.toplevel'

```

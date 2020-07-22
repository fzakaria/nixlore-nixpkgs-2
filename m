From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS Module for linux-surface kernel, or ZFS-DKMS Package
Date: Wed, 22 Jul 2020 16:30:10 +0000
Message-ID: <93504.c662554862@nixpkgs.nixlore.dev>
In-Reply-To: <93504@nixpkgs.nixlore.dev>
References: <93504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93504#issuecomment-662554862
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming using the following in the configuration file won't work, due to both the `kernelPackages` not including the `nixos-surface` value and the `zfs` value not having the correct build implementation in `pkgs`, correct?
```nix
{ config, ... }:
{
  imports = [ ./hardware-configuration ./nixos-surface/surface.nix ];
  boot.kernelPackages = [ surface ];
  boot.extraModulePackages = with config.boot.kernelPackages; [ zfs ];
}
```

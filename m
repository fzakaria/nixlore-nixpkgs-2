From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra service: fails to run
Date: Sat, 30 Jul 2022 11:50:43 +0000
Message-ID: <180435.c1200143843@nixpkgs.nixlore.dev>
In-Reply-To: <180435@nixpkgs.nixlore.dev>
References: <180435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180435#issuecomment-1200143843
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with the following `configuration.nix`:
```nix
{ config, pkgs, ... }:
{
  services.xserver.enable = true;
  services.xserver.displayManager.xpra.enable = true;
  services.xserver.displayManager.xpra.extraOptions = [ "--debug=all" ];
  documentation.nixos.enable = false;
  users.users.root.initialPassword = "toor";
}
```
and by running `NIXOS_CONFIG=$PWD/configuration.nix nixos-rebuild build-vm --no-flake && ./result/bin/run-nixos-vm`.

The problem is caused by [this line in xpra code](https://github.com/Xpra-org/xpra/blob/v4.3.4/xpra/server/server_util.py#L81). It tries to run `pythonX.Y` found in `$PATH`. I tried fixing it by adding `python3` to `xpra` wrapper script, but it didn't help.

I run out of time for today. I may continue in the future, but not promising it :-)

From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Wed, 27 Jan 2021 09:06:39 +0000
Message-ID: <106494.c768142317@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-768142317
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated from 20.03 to 20.09 yesterday without any configuration changes and I got hit with the same problem.

Here's my metadata (Yes, I'm also using lambda as shell prompt :smile:)

```
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2674.a058d005b3c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2674.a058d005b3c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Also, I'm running xfce as DM (`noDesktop  = true; enableXfwm = false;`) + Xmonad as WM.

As a workaround I created a systemd user service for xfce4-notifyd: 

```nix
{ config, lib, pkgs, ... }:

with lib;

let
  cfg = config.services.xfce4-notifyd;
in
  {
    options = {
      services.xfce4-notifyd = {
        enable = mkOption {
          type    = types.bool;
          default = false;
        };

        package = mkOption {
          type    = types.package;
          default = pkgs.xfce.xfce4-notifyd;
        };
      };
    };

    config = mkIf cfg.enable {
      systemd.user.services.xfce4-notifyd = {
        description = "XFCE4 notifyd";
        requires    = [ "graphical-session.target" ];
        after       = [ "graphical-session.target" ];

        serviceConfig = {
          ExecStart    = "${cfg.package}/lib/xfce4/notifyd/xfce4-notifyd";
          Restart      = "on-failure";
          RestartSec   = "1";
        };
      };
    };
  }
```

And then in my `configuration.nix`: 

```nix
{ config, lib, pkgs, ... }:

{
  imports = [
    ./xfce4-notifyd/default.nix
  ];

  services.xfce4-notifyd.enable = true;
}
```

Since I didn't restart my graphical session I just started it manually the first time: 

```bash
systemctl --user start xfce4-notifyd
```

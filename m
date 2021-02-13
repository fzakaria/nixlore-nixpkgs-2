From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xsessions rework
Date: Sat, 13 Feb 2021 08:51:09 +0000
Message-ID: <102322.rc575641529@nixpkgs.nixlore.dev>
In-Reply-To: <102322.rc570305046@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev> <102322.rc570305046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322#discussion_r575641529
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -441,39 +430,60 @@ in
> [...]
> -                  providedSessions = [ sessionName ];
> -                })
> -            )
> +          builtins.map
> +            ({dm, wm}: optional dm.supportExternalWM
> +              (let
> +                sessionName = "${dm.name}+${wm.name}";
> +                startup = dm.genStart wm.bin;

This should do (tested in vm)
```nix
{ pkgs, ... }:
{
  users.users.bob.isNormalUser = true;
  services.xserver = {
    enable = true;
    windowManager.xmonad.enable = true;
    displayManager = {
      autoLogin = {
        enable = true;
        user = "bob";
      };
      lightdm = {
        enable = true;
        greeter.enable = false;
      };
    };
  };
}
```
You can leave out the auto login stuff and log in manually as `bob` if you want.

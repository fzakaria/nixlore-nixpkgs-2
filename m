From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 20 Jan 2021 15:05:27 +0000
Message-ID: <91218.c763687913@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-763687913
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote the following "nix package" and start it via sway.
If I reload the sway config (via super+shift+c), it also fixes font rendering in waybar.

xdg.nix
```

{ config, pkgs, ... }:

let 
  xdg-fix = pkgs.writeScriptBin "xdg-fix.sh" ''
    #!${pkgs.bash}/bin/sh
    ${pkgs.systemd}/bin/systemctl --user stop xdg-desktop-portal
    ${pkgs.procps}/bin/pkill xdg-desktop-portal
    ${pkgs.procps}/bin/pkill xdg-desktop-portal-gtk
    ${pkgs.procps}/bin/pkill xdg-desktop-portal-wlr
    ${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal -v -r &
    ${pkgs.xdg-desktop-portal-gtk}/libexec/xdg-desktop-portal-gtk --replace --verbose &
    ${pkgs.xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr -l DEBUG -o DP-2 &
    
  ''; 


in
{
  environment.systemPackages =  [
    xdg-fix
  ];  

}
```

and in .config/sway/config:
```
exec_always /run/current-system/sw/bin/xdg-fix.sh
```

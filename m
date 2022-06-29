From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Wed, 29 Jun 2022 22:11:24 +0000
Message-ID: <153665.c1170546318@nixpkgs.nixlore.dev>
In-Reply-To: <153665@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#issuecomment-1170546318
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dxmh I was able to get a `udev` rule to do the work for me, maybe itll work for your purposes too. Unfortunately it only seems to work when resizing via edges/corners, not when making it full-screen/maximized
```nix
{ pkgs, ... }:

let 
  xrandr-auto = (pkgs.writeShellScriptBin "xrandr-auto" ''
    ${pkgs.xorg.xrandr}/bin/xrandr --output Virtual-1 --preferred
  '');
in {
  # ...
  services.udev.extraRules = ''
    ACTION=="change", KERNEL=="card0", SUBSYSTEM=="drm", ENV{DISPLAY}=":0", ENV{XAUTHORITY}="/home/noah/.Xauthority", RUN+="${xrandr-auto}/bin/xrandr-auto" 
  '';
  # ...
}
```

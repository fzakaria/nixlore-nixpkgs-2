From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Globally Defined Python Environment While Inside Qtile
Date: Wed, 11 Dec 2024 21:00:54 +0000
Message-ID: <186243.c2537164809@nixpkgs.nixlore.dev>
In-Reply-To: <186243@nixpkgs.nixlore.dev>
References: <186243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186243#issuecomment-2537164809
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rouzihiro the easiest way would be to use the qtile display manager session, for instance like this (copied from my own config):
```
security = {
  pam.services = {
    swaylock = { };
    login.enableGnomeKeyring = true;
  };
  polkit.enable = true;
};
hardware.graphics.enable = true;
xdg.portal = {
  enable = true;
  wlr.enable = lib.mkForce true;
  config.common.default = "wlr";
  extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
};  
programs = {
  xwayland.enable = true;
  dconf.enable = true;
  gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
};
services = {
  displayManager.sddm.enable = true;
  xserver.windowManager.qtile = {
    enable = true;
    extraPackages = pp: with pp; [ qtile-extras ];
  };
};
```

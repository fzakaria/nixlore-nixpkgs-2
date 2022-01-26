From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 17:02:23 +0000
Message-ID: <156830.c1022400623@nixpkgs.nixlore.dev>
In-Reply-To: <156830@nixpkgs.nixlore.dev>
References: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830#issuecomment-1022400623
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out I guess... though I'm not sure why it behaves like that.

I had this snippet in my config to enable the `wlr` portal as well as `gtk` when Gnome isn't enabled:
```nix
  xdg.portal =
    let
      gnome = config.services.xserver.desktopManager.gnome.enable;
    in
    {
      enable = true;
      wlr = {
        enable = true;
        settings = {
          screencast = {
            output_name = "eDP-1";
            max_fps = 30;
            exec_before = "pkill mako";
            exec_after = "mako";
            chooser_type = "default";
          };
        };
      };
      extraPortals = [ pkgs.xdg-desktop-portal-wlr ]
        ++ lib.optional (!gnome) pkgs.xdg-desktop-portal-gtk;
      gtkUsePortal = true;
    };
```

EDIT: seems like modifying `gtkUsePortal = !gnome` (maybe even removing it) and keeping the rest of the snippet intact makes both Gnome work, as well as not breaking Sway screen sharing on Firefox.

Thanks for the pointers!

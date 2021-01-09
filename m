From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ugly font rendering in GTK apps when using xdg-desktop-portal
Date: Sat, 09 Jan 2021 15:16:52 +0000
Message-ID: <108855.c757303641@nixpkgs.nixlore.dev>
In-Reply-To: <108855@nixpkgs.nixlore.dev>
References: <108855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108855#issuecomment-757303641
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I had some time to do some testing / investigation, and it seems that when GTK is using portals, it will communicate with the portal to get some information like font settings ([source](https://github.com/flatpak/flatpak/issues/2861)). So, the quick fix I have right now is to modify your config in two places:
```nix
{ pkgs, config, ... }:

{
  # ----8<----

  # Added the GTK portal which seems to be always needed for GTK applications
  xdg.portal.extraPortals = with pkgs; [ xdg-desktop-portal-wlr xdg-desktop-portal-gtk ];

  # Make xdg-desktop-portal aware of each portals (should be upstreamed)
  systemd.user.services.xdg-desktop-portal.environment = {
    XDG_DESKTOP_PORTAL_DIR = config.environment.variables.XDG_DESKTOP_PORTAL_DIR;
  };

  #  ----8<----
}
```
Then, when sway starts, I often see xdg-desktop-portal-gtk failing, I think because it is started before the display is up. I just restart it with `systemctl --user restart xdg-desktop-portal-gtk.service` and with that Dino seems to have proper fonts :tada:

I think we also should be looking at `systemctl --user import-environment` with variables like `XDG_CURRENT_DESKTOP`, and maybe link the portals to `graphical-session.target` to avoid starting them too early?

I don't think this issue is completely a NixOS issue, but I do agree that the amount of research to make to have a working sway desktop with portals is a bit overboard.

On an unrelated note, it seems that the wlroots portal crashes. It's true that I'm the official maintainer of the package, but I haven't had the time to switch my desktop to Pipewire, so I am not using it actively yet :confused:. I'll try to find where the crash comes from, but I definitely wouldn't mind a helping hand.

From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-gtk breaks font hinting
Date: Wed, 15 Jul 2020 20:02:46 +0000
Message-ID: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I noticed that enabling some XDG options, it breaks my GTK fonts:

```
    # disable, making fonts look terrible in wofi/termite
    #xdg.portal.enable = true;
    #xdg.portal.gtkUsePortal = true;
```

Then when working on firefox and pipewire-0.3 patching today, I noticed this in @calbrecht's repo: https://github.com/calbrecht/nixpkgs-overlays/blob/11e28f1b10e48446811839680dec66691b57667b/nixpkgs/pkgs-overlays/xdg-desktop-portal-gtk/default.nix

```nix
self: pkgs:
pkgs.xdg-desktop-portal-gtk.overrideAttrs (old: {
  buildInputs = old.buildInputs ++ [
    # portal needs schema org.gnome.settings-daemon.plugins.xsettings
    # else it will not hint the fonts
    pkgs.gnome3.gnome-settings-daemon
  ];
})
```


It looks like we might want to fix this in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93199

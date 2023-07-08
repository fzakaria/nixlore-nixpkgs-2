From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 08 Jul 2023 03:50:48 +0000
Message-ID: <160923.c1626719792@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1626719792
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Slabity which portal do you have configured?

I'm just gonna post what I think is relevant. Here's what I have for my NixOS configuration:

```nix
programs.sway = {
  enable = true;
  wrapperFeatures.gtk = true;
};

environment.sessionVariables = {
  GTK_USE_PORTAL = "1";
};

xdg.portal = {
  enable = true;
  wlr.enable = true;
  extraPortals = with pkgs; [ xdg-desktop-portal-gtk ];
  #xdgOpenUsePortal = true;
};
```

And for home-manager:

```nix
wayland.windowManager.sway = {
  enable = true;
  systemd.enable = true;
  package = null;
  config = { ... };
};
```

I'm not entirely sure if I need to run some sort of `systemd` or `dbus-*` command to my startup, but I had what was on the unofficial NixOS wiki here for a bit: https://nixos.wiki/wiki/Sway

Though neither the `dbus-sway-environment` or `configure-gtk` parts affected the behavior, so I no longer have them.

My full config can be found here: https://github.com/Slabity/nix-flakes

From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk breaks font hinting
Date: Mon, 28 Dec 2020 21:08:26 +0000
Message-ID: <93199.c751864644@nixpkgs.nixlore.dev>
In-Reply-To: <93199@nixpkgs.nixlore.dev>
References: <93199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93199#issuecomment-751864644
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know if my config has anything special, but with current nixos-unstable (21.03pre259928.2f47650c2f2 (Okapi)) I do experience the issue.

```nix
{
  xdg = {
    icons.enable = true;
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-wlr
      ];
      gtkUsePortal = true;
    };
  };
}
```

Even stranger: `ps axu | grep portal` show no `-gtk` nor `-wlr` portal running, only plain `xdg-desktop-portal` processes.

I am a bit lost here. Just reverted for now, but I am far from making https://github.com/calbrecht/nixpkgs-overlays work.

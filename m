From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Simplify screen sharing
Date: Tue, 20 Jul 2021 11:48:17 +0000
Message-ID: <123034.c883328338@nixpkgs.nixlore.dev>
In-Reply-To: <123034@nixpkgs.nixlore.dev>
References: <123034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123034#issuecomment-883328338
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siraben why does screen sharing break if `xdg-desktop-portal-wlr` is twice in `extraPortals`?

Not sure why but I can replicate it with 

```nix
  xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk # optionally remove
      ];
      gtkUsePortal = true;
    };
  };
```

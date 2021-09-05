From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Sun, 05 Sep 2021 18:04:53 +0000
Message-ID: <106494.c913199839@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-913199839
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!


@romildo 
The autostart file is indeed correctly provided, but that only helps if ones WM/DE is XDG Autostart compliant. Xmonad is not, which is why I was affected, other environments might also lack XDG Autostart.

Given the pull request I managed to track down the regression:
https://gitlab.xfce.org/apps/xfce4-notifyd/-/issues/27

As for everyone else, the linked PR is a permanent fix. Autostart users should not be affected. The following is a morally correct workaround until the PR hits a nix channel in case any other users are affected by this and don't want to wait.


```nix
let
  xfceOverlay = self: super: { xfce = super.xfce // {
      xfce4-notifyd = super.xfce.xfce4-notifyd.overrideAttrs (old: {
        configureFlags = (old.configureFlags or []) ++ [ "--enable-dbus-start-daemon" ];
      });
    };
  };
in
{
  config = {
    nixpkgs.overlays = [ xfceOverlay ];
  };
}
```

Once PR is merged I will close this issue.

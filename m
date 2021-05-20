From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Thu, 20 May 2021 17:59:31 +0000
Message-ID: <123724.c845344459@nixpkgs.nixlore.dev>
In-Reply-To: <123724@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-845344459
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need something like this:
> 
> ```nix
> services.pipewire.enable = true;
> xdg.portal.enable = true;
> xdg.portal.gtkUsePortal = true;
> xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-wlr pkgs.xdg-desktop-portal-gtk ];
> ```

Thank you, this worked. Btw, only `xdg-desktop-portal-gtk` is needed:
the other is already included by the sway module.

Screen sharing is working fine, now.

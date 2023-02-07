From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to start xdg-desktop-portal-gnome after logging on Gnome
Date: Tue, 07 Feb 2023 16:39:30 +0000
Message-ID: <206630.c1421077750@nixpkgs.nixlore.dev>
In-Reply-To: <206630@nixpkgs.nixlore.dev>
References: <206630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206630#issuecomment-1421077750
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed a bug report over at home-manager, but it seems it's not that the services are starting early, but the graphical session is started even before starting the DE. https://github.com/nix-community/home-manager/issues/3628#issuecomment-1407798125
> Hi,
>
>I believe the "start too early" bug you are referring to is a NixOS bug (IMO).
> https://github.com/NixOS/nixpkgs/blob/33867e8d862dbbe1ea2db5ca04dbe630c957db86/nixos/modules/services/x11/display-managers/default.nix#L91-L104
>NixOS' session scripts starts the user graphical session even before starting the desktop enviroment.
It's likely that when the graphical-session.target is started, the variables $XDG_SESSION_TYPE, $XDG_CURRENT_DESKTOP and $XDG_SESSION_DESKTOP are unset.

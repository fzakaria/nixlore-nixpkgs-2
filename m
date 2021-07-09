From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Fri, 09 Jul 2021 01:06:52 +0000
Message-ID: <129442.c876839484@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876839484
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I perfer to make a wrapper.

Currently, x11 is also worked with a wrapper. You can check
xsessionWrapper in <nixpkgs/nixos/modules/services/x11/display-manager/default.nix>.
Then desktop-manager is also worked with a wrapper in
services.xserver.desktopManager.session.start
(<nixpkgs/nixos/modules/services/x11/desktop-managers/default.nix>).

Seong Yong-ju ***@***.***> writes:

> @Vonfry
>> Is there a startup script for wayland like xprofile?
>
> Basically, no.
>
> We have 2 ways to set environment for Wayland session:
> 1. Write in `pam-environment` & let display manager read it
> 1. Make a wrapper for desktop manager (just like `extraSessionCommands` in Sway)

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg user directories not working by default
Date: Fri, 14 Aug 2020 17:16:38 +0000
Message-ID: <95276.c674176594@nixpkgs.nixlore.dev>
In-Reply-To: <95276@nixpkgs.nixlore.dev>
References: <95276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95276#issuecomment-674176594
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, so it works in GNOME and KDE but no other session? (except for enlightenment which manually runs the binary)

The two keys at the bottom for gnome and kde are directives to their session managers of when this autostart should be ran (at the very beginning). This autostart doesn't have like an `OnlyShowIn` which would prevent it from starting outside certain DE either. So I believe if this is installed and the DE supports the xdg autostart spec it will be ran.


By looking through nixpkgs https://github.com/NixOS/nixpkgs/search?q=xdg-user-dirs&unscoped_q=xdg-user-dirs I've added it in desktop environments that support it.

I think a similar situation came up in https://github.com/NixOS/nixpkgs/issues/61539 where people are using no desktop manager but a window manager. The solution for that issue was using the home-manager module which uses systemd services (while gnome-keyring doesn't have systemd services yet, and they'd probably depend on gnome session anyways).

We actually use this type of solution for nm-applet https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/nm-applet.nix#L11 (which I didn't exactly sign off on) because it's a popular program for those aforementioned users. I think it would be possible to do the same with xdg-user-dirs-update. Arch linux does this with a user service https://github.com/archlinux/svntogit-packages/blob/packages/xdg-user-dirs/trunk/xdg-user-dirs-update.service.
Though, we would lose the directives to gnome and plasma's session managers. 

cc @jtojnar

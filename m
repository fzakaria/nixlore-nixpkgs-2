From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Fri, 16 Aug 2024 12:58:46 +0000
Message-ID: <102542.c2293465746@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-2293465746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> moving services.xserver.displayManagers and services.xserver.desktopManagers into services.displayManagers and services.desktopManagers

That should be done for anything that supports wayland like it was already done for sddm and plasma 6.

> adding assertions to both displayManagers and desktopManagers that check if a supported displayServer is enabled

No. This cannot be done for Wayland and for xserver the modules should already enable it, requiring you to use lib.mkForce to turn it off and if we are at that point, we don't need to stop people because they hopefully know what they are doing.

> adding the services.displayServer namespace which would include xorg and wayland

We already have that in https://github.com/NixOS/nixpkgs/blob/1eba13418b8434cc037707b1a62d9dbfe6caefa4/nixos/modules/services/misc/graphical-desktop.nix#L12 . The condition is based on the assumption that every user has xserver on or is using the systemd displayManager unit. If there rises the need for another condition we can probably turn that into a proper option.

> so that services.displayServer.wayland.enable = true; would enable all required services that need to be enabled in order to make Wayland work for example

Lets take Plasma 6 as an example which uses kwin as the x11 window manager and wayland compositor. It is for wayland and x11 installed. It is also used as the [wayland compositor for sddm](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktop-managers/plasma6.nix#L255) to reduce incompatibilities by using weston if sddm is using wayland. And it has an [optional security wrapper](https://github.com/NixOS/nixpkgs/commit/def8d7e2549f2b2eb54d1115833cd814ffb0ba14).

The 2nd and 3rd points are not required but should probably be on by default and they reduce closure size or are basically free.

So for Plasma 6 that option would be either very empty and basically not worth it to do.

What would be a better use case? I can't think of one.

----

> It looks like a simple refactoring of some xserver-specific code.

The code wasn't xserver specific, hence it never really belonged into xserver. Those are generic bits that are also required for wayland things, basically anything that is a graphical desktop.

> Is there any documentation for this?

There is as much documentation as there was before. Basically the module is a collection of random bits any desktop wants to enable all the time no matter if it is xorg, wayland, full fledged like gnome or plasma or bare bones like sway.

> For example, the original issue describes adding a new displayServer namespace, that would hypothetically provide a unified way to switch between X11 and Wayland for desktop/displayManagers that support both. Something along the lines of

Most desktops have one recommended way to run and you should not really run the other. Gnome and Plasma 6 should be run with Wayland. Plasma 5 should be run with Xorg. i3 is xorg and sway is wayland. There is not really a demand to super duper abstract this and it would make things probably only more complicated as they are already.

> Choose one
> services.displayServer.xserver.enable = true;
> services.displayServer.wayland.enable = true;

As one of the plasma maintainers, we only want people to choose wayland for 6 and xorg for 5.

Plasma 5's wayland support is incomplete and a bit buggy and upstream didn't recommend it and for Plasma 6 wayland is recommended way while you can switch back to xorg, we don't want to invest much of our limited time into that.

> services.displayManager.defaultSession

Plasma 6 has a reasonable default for this https://github.com/NixOS/nixpkgs/blob/745bed037145214b3c1612fabbbe26a3758f1fcb/nixos/modules/services/desktop-managers/plasma6.nix#L250 and you are not forced to change this option, you can also change it with every login or let SDDM remember your last choice.

> services.displayManager.sddm.wayland.enable

That is just about what SDDM itself uses and totally independent of what the actual desktop is using. Plasma 6 tells SDDM to use kwin for the compositor if sddm.wayland.enable is true. At some point we are probably going to switch that over.

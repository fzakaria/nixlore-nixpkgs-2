From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Sat, 15 May 2021 11:18:42 +0000
Message-ID: <102542.c841642325@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-841642325
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the renaming might be a bit difficult as Wayland compositors are different from X11 WMs/DEs. `services.displayManagers` (or `services.loginManagers`) sounds like a good idea as those can use and support X11, Wayland, or both (and there are even ones for virtual consoles). Not sure about the rest. Maybe there should be a `services.wayland.$compositor` (but that wouldn't work for big DEs like Gnome and KDE that support both X11 and Wayland sessions)?

> We might also want to rename services.xserver.windowManager, but I can't find a single window manager under that set that supports Wayland.

Yeah, that shouldn't be necessary as WMs are X11 specific (though I guess there could be a Wayland compositor/library that supports implementing WMs).

> I think we also need to create a common session wrapper for all display managers and then specialize Wayland & X session wrappers on top of it.

Yes, that would be great. See #109546.

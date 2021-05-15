From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Sat, 15 May 2021 15:31:09 +0000
Message-ID: <102542.c841680354@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-841680354
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.displayManagers (or services.loginManagers) sounds like a good idea as those can use and support X11, Wayland, or both (and there are even ones for virtual consoles).

Oh, I like `services.loginManager`. It's much clearer and less tied to X.

> Not sure about the rest. Maybe there should be a services.wayland.$compositor (but that wouldn't work for big DEs like Gnome and KDE that support both X11 and Wayland sessions)?

I think for those we should just use `services.windowManager`, and possibly keep `services.xserver.windowManager` for X11 specific window managers. I suppose we can also use `services.wayland.$compositor` for Wayland specific window managers, but any Wayland compositor is also a window manager and could fit in `services.windowManager`.

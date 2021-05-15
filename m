From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Sat, 15 May 2021 02:34:40 +0000
Message-ID: <102542.c841586861@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-841586861
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely think it's a good idea to rename `services.xserver.displayManager` & `services.xserver.desktopManager`, but I don't think we should introduce `services.displayServer`.

Mutter, KWin, Sway, Weston, etc... all implement the Wayland protocol in the same way that X11 implements the X protocol. There's no Wayland display server that's separate from the window manager like there's X11 for the X protocol.

We might also want to rename `services.xserver.windowManager`, but I can't find a single window manager under that set that supports Wayland. Sway is configured under `programs.sway`, while Mutter & KWin are packaged together with Gnome & Plasma.

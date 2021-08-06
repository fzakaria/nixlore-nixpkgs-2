From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: make it run using systemd and wayland
Date: Fri, 06 Aug 2021 16:04:21 +0000
Message-ID: <117102.c894360088@nixpkgs.nixlore.dev>
In-Reply-To: <117102@nixpkgs.nixlore.dev>
References: <117102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117102#issuecomment-894360088
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started trying this out today because I have a new multi-monitor setup that benefits from different scaling on each screen. Here are some problems I ran into:

1. Notifications steal focus, as mentioned above. This basically makes it unsuitable for daily use.
2. Window thumbnails are broken in the taskbar, but work in other places like the window switcher (aka `Alt-Tab`).
3. Colors are weird in ~Firefox~ XWayland apps on one display. "Green" is now more of an "olive" color.
4. VS Code is blurry under scaling. Workaround: https://github.com/microsoft/vscode/issues/109176#issuecomment-846645377
5. The taskbar shows a generic icon for X11 applications.
6. Context menus sometimes disappear.
7. GTK applications are not themed correctly. Instead of getting Breeze, they fall back to Adwaita and have the wrong window decorations and cursors. This also affects the file chooser in Electron applications.
8. The clock widget is missing from the lock screen.

Despite these flaws, I think the situation is definitely good enough that we can consider merging this pull request as long as X11 is still the default Plasma session.

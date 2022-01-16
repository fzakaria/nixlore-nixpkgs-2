From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Sun, 16 Jan 2022 21:17:58 +0000
Message-ID: <152914.c1013954224@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1013954224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did any of these work in the past?

- I believe Okular is Qt-based so no surprise there.
- Lutris is [GTK 3](https://github.com/lutris/lutris/blob/66675a4d5537f6b2a2ba2b6df0b3cdf8924c823a/lutris/gui/application.py#L30) so I would expect it to work unless the app does something.
- FIrefox probably uses something weird – maybe it just detect if theme is dark or light and use its own theme that most closely matches.

I would suggest using plain demo apps for testing:
- `nix-shell -I nixpkgs=channel:nixos-unstable -p gtk3.dev --run gtk3-widget-factory`
- `nix-shell -I nixpkgs=channel:nixos-unstable -p gtk4.dev --run gtk4-widget-factory`
- `nix-shell -I nixpkgs=channel:nixos-unstable -p libadwaita.devdoc --run adwaita-1-demo`

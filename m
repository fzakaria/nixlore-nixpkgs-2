From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove the custom Plasma session script
Date: Sat, 05 Dec 2020 02:59:07 +0000
Message-ID: <105942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105942
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom Plasma [session script](https://github.com/NixOS/nixpkgs/blob/0cc6e0a4106f3fc1cc0b765ab0f17b697c3d910d/nixos/modules/services/x11/desktop-managers/plasma5.nix#L195) must be removed so that the display manager will use the `.desktop` files instead. This is necessary to support Plasma on Wayland. It would also fix a bug where Plasma can be loaded with an unsupported window manager. The steps that currently run in the session script must still run at start-up; we should look at what Gnome does here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105942

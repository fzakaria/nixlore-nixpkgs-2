From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: request: xdg-desktop-portal-gtk variant that doesn't pull in GSD/networkmanager/etc
Date: Wed, 03 May 2023 17:11:00 +0000
Message-ID: <229702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229702
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In https://github.com/NixOS/nixpkgs/pull/229600, I made a misguided attempt to remove GSD (gnome-settings-daemon) from `xdg-desktop-portal-gtk`.

As a Sway user, I don't think GSD is doing me much good. I don't use X11 or Xsettings.

I think we should have a way to build `xdg-desktop-portal-gtk` with the appropriate options+inputs so as to build a more minimal version appropriate for Sway users.

Rationale:
1. GSD pulls in NM which pulls in all sorts of stuff
2. Those deps are large
3. Those deps often use gobject introspection and those don't cross-compile well.

I use `iwd/iwctl` everywhere, and thus really don't want NM in my closure / on my system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229702

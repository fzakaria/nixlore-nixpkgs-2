From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 23 Mar 2023 03:59:43 +0000
Message-ID: <218143.rc1145654894@nixpkgs.nixlore.dev>
In-Reply-To: <218143.rc1145649794@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev> <218143.rc1145649794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#discussion_r1145654894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix

Looking a bit more on the code it just [updates `Gtk/IMModule` key in XSettings](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/27bc0889c87a49100bf4b1c0ecf01be1629ff9c6/plugins/xsettings/gsd-xsettings-manager.c#L1348) when GTK’s IM module changes. But the corresponding GTK’s setting defaults to an empty string and does not appear to change. So on X the XSettings value will be incorrect without IBus installed. Still not sure what XSettings is for, though. **Edit:** I guess the g-s-d code is for keeping XSettings in sync with GtkSettings for the benefit of XWayland apps (on Wayland GtkSettings use GSettings instead of XSettings).

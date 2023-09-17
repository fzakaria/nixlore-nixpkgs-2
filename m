From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 17 Sep 2023 07:35:04 +0000
Message-ID: <247766.c1722414980@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1722414980
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now reading the changes in xdg-desktop-portal, it looks like we will want \*desktops to add `${DESKTOP}-portals.conf`, the docs is at https://github.com/flatpak/xdg-desktop-portal/blob/main/doc/portals-conf.rst, so:

- [x] [KDE](//invent.kde.org/plasma/xdg-desktop-portal-kde/-/merge_requests/196) (fixed)
- [x] DDE (workarounded in nixpkgs)
- [x] [GNOME](//gitlab.gnome.org/GNOME/gnome-session/-/issues/114) (fixed)
- [ ] [GNOME Flashback](//gitlab.gnome.org/GNOME/gnome-flashback/-/issues/91) (the gnome one should work)
- [x] [MATE](//github.com/mate-desktop/mate-desktop/issues/574) (fixed)
- [x] [Cinnamon](//github.com/linuxmint/cinnamon/issues/11857) (workarounded in nixpkgs)
- [x] [Xfce](//gitlab.xfce.org/xfce/xfce4-session/-/issues/181) (backported)
- [x] [Pantheon](//github.com/elementary/session-settings/issues/69) (backported)
- [x] [Budgie](//github.com/BuddiesOfBudgie/budgie-desktop/issues/436) (waiting for a release)
- [ ] ... (view [full list](https://udd.debian.org/cgi-bin/bts-usertags.cgi?user=xdg-desktop-portal%40packages.debian.org&tag=portals.conf))

From the cinnamon issue:

> As a result of not providing an `x-cinnamon-portals.conf` file, x-d-p falls back to only using the portals that have `UseIn=X-Cinnamon`. This includes x-d-p-xapp but not x-d-p-gtk. The result is that there is no portal for interfaces that are not implemented in x-d-p-xapp, notably FileChooser and OpenURI, which are important/basic functionality for sandboxed apps.

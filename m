From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: timeline: crashes on file dialog
Date: Mon, 14 Mar 2022 15:53:26 +0000
Message-ID: <164127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164127
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re #162503, the `timeline` package crashes with

> (.timeline-wrapped:2422797): GLib-GIO-ERROR **: 17:05:40.072: No GSettings schemas are installed on the system
> Trace/breakpoint trap (core dumped)

when a file dialog is opened (eg. file -> open).

The rest of the program seems to work.

I tried adding wrapGAppsHook, gsettings-desktop-schemas, and glib, but none of those fixed it.

I'm running awesome wm, nixos 21.11

cc @davidak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164127

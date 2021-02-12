From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Fri, 12 Feb 2021 12:12:14 +0000
Message-ID: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spun out of https://github.com/NixOS/nixpkgs/pull/111786.

This will remove code once added into our systemd fork looking for system units in `/etc/systemd-mutable/system` and user units in `/etc/systemd-mutable/user`.

This was initially added as a place for dysnomia/disnix to drop imperative units, which has been removed from nixpkgs, as its module was broken for over a year. In [that PR](https://github.com/NixOS/nixpkgs/pull/110799), there has been some discussion about re-introducing dysnomia, but even with it getting re-introduced, I don't think we should read from that folder by default, due to the following reasons:

 - [We already have too many patches on top of systemd](https://github.com/NixOS/nixpkgs/issues/80038).
 - Adding support for a location that's not read on any other distribution (nor documented) is confusing.
 - We link applications that might run on non-NixOS systems against the nixpkgs systemd. systemd has some path lookup methods implemented, and we shouldn't return paths that the systemd running on another distro doesn't read from.

IMHO, `/run/systemd/system` is the right place to drop imperative unit files, which is already supported in vanilla systemd. If unit files need to be persisted across reboots, there could be a script copying them over from another place (something like `/var/lib/name-of-tool/system-units` for example). With garbage collection being active, there's no guarantee these store paths are still available anyways, so having some sanity checking there might be desirable anyways.


###### Motivation for this change
https://github.com/NixOS/nixpkgs/issues/80038

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112891
base-commit: 53a0c2878b4315aa44d4fc46e4278476767d9af8

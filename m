From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd.lib was removed
Date: Thu, 01 Oct 2020 08:23:08 +0000
Message-ID: <99240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99240
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

#94354 removed `systemd.lib`. Thus anything that had `systemd.lib` in its closure now depends on `systemd`, which causes a significant closure size increase. For instance, the Emacs closure grew by 85 MiB, and `dbus.lib` (which many packages depend on) grew by 119 MiB. Making things worse, `systemd` currently depends on another copy of `systemd`.

**Expected behavior**

We should bring back `systemd.lib`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99240

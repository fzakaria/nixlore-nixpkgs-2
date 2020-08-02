From: "vorot93" <vorot93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox stutters when not set as default browser
Date: Sun, 02 Aug 2020 02:26:02 +0000
Message-ID: <94502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94502
X-GitHub-Login: vorot93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox kept freezing on startup, opening preferences, interacting with address bar, etc.

Profiler output:
https://share.firefox.dev/2PhbAqx
Apparently freezes happened because of [code responsible for checking default browser](https://dxr.mozilla.org/mozilla-central/source/browser/components/preferences/main.js#1272).

After setting Firefox as default browser the freezes went away.

After deleting `~/.config/mimeapps.list` Firefox started freezing again.

nixos-unstable-small, Firefox 79, GNOME 3.36.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94502

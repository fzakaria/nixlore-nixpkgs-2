From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make GIO_EXTRA_MODULES a session variable
Date: Mon, 14 Jun 2021 12:26:40 +0000
Message-ID: <126832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126832
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, Thunar doesn't render thumbnails for files in the trash, because the tumbler instance started by dbus can't find the gvfs GIO extra modules (tumbler doesn't depend on gvfs so they're not added to `GIO_EXTRA_MODULES` in the `wrapGAppsHook` wrapper, if I understand things correctly).

This PR makes `GIO_EXTRA_MODULES` a `sessionVariable` instead of a `variable` in the three modules that define it, including the gvfs module. This shouldn't break anything, and I have confirmed that it fixes my issue.

cc @worldofpeace @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126832
base-commit: e8d07ac0d9c5885eabbd109ad632f2d1fce601d7

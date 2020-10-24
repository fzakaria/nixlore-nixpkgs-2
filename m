From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gtk3: Use tracker3 for search
Date: Sat, 24 Oct 2020 09:42:02 +0000
Message-ID: <101537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101537
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream [recommends](https://discourse.gnome.org/t/gnome-3-38-uses-tracker-3-by-default-but-one-core-app-still-uses-tracker-2/4191) to build GTK 3 with Tracker 3 enabled. Without it, according to my tests, the search only affects the current directory.

But previously `tracker` depended on `gtk3` through `libsoup` → `sysprof` → `gtk3`, which only got resolved in https://github.com/NixOS/nixpkgs/pull/101528, and, what is more, even now through `wrapGAppsHook`. To resolve this, I created `wrapGAppsNoGuiHook`, which does not propagate dependencies needed for graphical programs. I tried to document it, when I noticed GdkPixbuf loaders are not mentioned so I added a docs section before I forget.

This is yet untested, will need to check what happens when user tries to search in GTK file dialogue on systems without Tracker D-Bus service.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101537
base-commit: 9350d9de4742a9bdf71a374430d4e1bfc9dbfefd

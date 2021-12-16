From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.gnome: add autologin delay to catch GDM failures
Date: Thu, 16 Dec 2021 15:39:02 +0000
Message-ID: <150980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150980
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a 1 second delay to autologin for the `gnome` test, which would have caught #149539.

We still have a 0-delay autologin test in `gnome-xorg`, in case there's ever an issue that only arises with `AutomaticLoginEnable`.

The test times out on failure because it's waiting for a file to appear; is there a way to make it watch for failures *while* it waits?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150980
base-commit: 8fe985265f73b57f499ee225d4aac424fbe8d3c8

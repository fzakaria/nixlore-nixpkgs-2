From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:12:39 +0000
Message-ID: <127724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a package for the latest WikidPad master commit and closes #55681.

The previous stable versions, 2.2 and 2.3 (not in nixpkgs), still used Python 2 and wxGTK 2.

IIUC the first release to use Python 3 is tagged `WikidPad-2-4-alpha01`.

The setup.py (as far as I can tell) doesn't do standard things like making a wheel,
or running the test infrastructure, so I just copy the source to $out and a wrapper to $out/bin.

With respect to packaging, the following things are done:
- wrapGAppsHook because it's a GTK app.
- WikidPad has it's own sqlite.so wrapper, so we add sqlite to LD_LIBRARY_PATH

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127724
base-commit: 09ee9f4c72d8b564bd6f3e26f1911404883a6a61

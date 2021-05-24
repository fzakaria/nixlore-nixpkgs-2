From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Mon, 24 May 2021 08:52:53 +0000
Message-ID: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aeeee447bcc181d57a19d348f857326f4e1959fe.

The Nix bug that caused `extra-sandbox-paths` not to be recognized has been fixed some months ago (https://github.com/NixOS/nix/commit/b87f84cf55b4ca666b31c511e2489789e3322da4), and hardcoding `sandbox-paths` in `nix.conf` breaks Nix by overriding the default `/bin/sh=/nix/store/...busybox.../bin/busybox`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124237
base-commit: bd249526ff5fdfa797673e8f42a99a97c9179c45

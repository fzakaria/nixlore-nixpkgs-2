From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/activation: merge `/bin` into `/usr`
Date: Wed, 03 Aug 2022 17:33:45 +0000
Message-ID: <185040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185040
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion in https://github.com/NixOS/nixpkgs/issues/184826 and https://github.com/systemd/systemd/issues/24191, fix the situation in NixOS by making `/bin` a symbolic link to `/usr/bin`.

Before migrating existing setups, check that `/bin` only contains `sh` to avoid deleting things a user might have put in `/bin` (although they shouldn't have!). I'm not sure whether we should error out in this scenario or just continue with the activation.

Note that reverting a merged-`/usr` system to an unmerged configuration has no effect, since `mkdir -p` will succeed if `/bin` is a symlink.

Also, replacing the `/bin` directory with a symlink isn't an atomic operation so `/bin/sh` will be gone for a short time on the first migration, and AFAICT there's no easy way around that since removing a non-empty directory is not a primitive operation.

Tested on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185040
base-commit: 951c50ec6dfc10324374d905edb2c028a284859e

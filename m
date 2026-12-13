From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] wordcraft: 0.18.1 -> 0.21.0 (#600749)
Date: Sun, 13 Dec 2026 06:49:32 +0000
Message-ID: <601716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601716
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #600749 (`wordcraft: 0.19.1 -> 0.21.0`, commit f635c03319655834a4a68d174d8f1b17bac43d4b), whose automatic backport to `release-26.11` failed.

Changelog: https://github.com/storytold/wordcraft/releases/tag/v0.21.0

Conflict resolution: `release-26.11` still has 0.18.1 (0.19.1 was never backported), so the version jump here is 0.18.1 -> 0.21.0. Resolved by taking the master version of `pkgs/by-name/wo/wordcraft/package.nix`, so the resulting file is identical to master at 0.21.0. This also includes the `set_startup_update_check(false)` substitution (added on master after the release branch point, 5b49f2e1db14), which is part of the 0.21.0 package definition on master.

Tested by building locally:

```
nix build .#wordcraft
./result/bin/wordcraft --version     # wordcraft 0.21.0 (dev)
./result/bin/wordcraft-cli --version # wordcraft-cli 0.21.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601716
base-commit: d178853e02fef92a1be3e1b8b454e90b82356e07

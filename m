From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Fix fsck with systemd 251.6 and later
Date: Tue, 15 Nov 2022 01:21:53 +0000
Message-ID: <201266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201266
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 251.6 of systemd introduced a [small change](https://github.com/systemd/systemd-stable/commit/73db7d99323c236625656f906eb4e429613d324b) that now checks whether the `fsck` command is available in *addition* to the filesystem specific `fsck.$fsname` executable.

When bumping systemd to version 251.7 [on our side](https://github.com/NixOS/nixpkgs/commit/844a08cc06b5c0703ba37f2318ef5b7d90665d04), we introduced that change. This subsequently caused our `fsck` test to fail and it looks like this was an oversight during the [pull request](https://github.com/NixOS/nixpkgs/pull/199618) introducing the bump.

Since the `fsck` wrapper binary is in `util-linux`, I decided to address this by adding `util-linux` to `fsPackages` because `util-linux` is already part of the closure of any NixOS system so the impact should be pretty low.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201266
base-commit: 032b5c19b09e8bb9b80eba484b58d1b525dc609d

From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lxd: disable cgroup v2 when LXD is active
Date: Mon, 04 Jan 2021 10:09:58 +0000
Message-ID: <108380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108380
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/c76891314d2f84a75c6591c9e568bca6019b940f changed systemd to use cgroup v2 by default, which kinda-sorta broke lxd, as its support for unified hierarchy is rather poor - e.g. setting CPU limits doesn't work and I've had some issues with nested systemd instances.

Our test for LXD - `nixos/tests/lxd.nix` - would've caught this (as it _currently fails_ on `master`), but TBH I'm not sure why it wasn't ran :/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108380
base-commit: 174267e601bc2d525a685084d9712841b3ef93da

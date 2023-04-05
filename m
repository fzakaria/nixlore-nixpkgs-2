From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] default-crate-overrides.nix: prevent `git fetch`
Date: Wed, 05 Apr 2023 22:50:51 +0000
Message-ID: <224893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build.rs script shipped with evdev-sys attempts to detect cross    compilation and uses a completely different codepath which does a    `git fetch` inside the build script.  This doesn't work in nixpkgs.

This PR adds a `touch libevdev/.git` to trick the `build.rs` into    thinking that it is not necessary to do a `git fetch`.

Thanks to @figsoda for finding this more-elegant solution to the    problem (my original solution needed to patch `build.rs`):

https://github.com/NixOS/nixpkgs/pull/224893#pullrequestreview-1373809617

Tested on:
- [x] `aarch64-linux` (cross from `x86_64-linux`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224893
base-commit: 06c63bcc53f399258dd1a8cc70fa0360447ddc42

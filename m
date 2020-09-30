From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/gnome3: launch gnome-shell wayland with RT scheduling"
Date: Wed, 30 Sep 2020 06:55:41 +0000
Message-ID: <99147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99147
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This reverts commit 927a6fdaad493044f2344cba73e6310d3450ca00.

Fixes:
https://github.com/NixOS/nixpkgs/issues/90201
https://github.com/NixOS/nixpkgs/issues/90184
https://github.com/NixOS/nixpkgs/issues/86730

That commit adds support for an experimental feature that is disabled by default and has caused multiple people to waste hours debugging. [To quote the author of the commit](https://github.com/NixOS/nixpkgs/issues/90201#issuecomment-683304279):

>I've kinda forgot about the issue, but we should probably disable the wrapper for now since it breaks things (would be nice to get into 20.09). Regardless of our understanding the underlying issue, it's a fairly minor feature which probably aren't used by many people (especially since it's not enabled by default).

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99147
base-commit: 47e704be1e96c77d96e1ebccc26a2b52d87b9e54

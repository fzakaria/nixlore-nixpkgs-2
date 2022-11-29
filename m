From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nix-daemon: allow registry paths to be... paths
Date: Tue, 29 Nov 2022 13:18:34 +0000
Message-ID: <203595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203595
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently paths are handled by [`types.package`](https://github.com/NixOS/nixpkgs/blob/343ea4052c014657981f19b267e16122de4264e6/lib/types.nix#L457-L473), whose semantics are a bit of a mess. In particular, it converts path values to derivations using `toDerivation`, which will lead to problems when flake `outPath`s become paths in https://github.com/NixOS/nix/pull/6530.

This change makes the "incompatible changes" section in the above PR obsolete: `nix.registry.nixpkgs.flake = nixpkgs;` works as expected (the flake is copied to the store).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203595
base-commit: 343ea4052c014657981f19b267e16122de4264e6

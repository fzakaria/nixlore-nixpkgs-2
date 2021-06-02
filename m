From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Wed, 02 Jun 2021 19:54:39 +0000
Message-ID: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A bunch of people gathered to implement something like https://github.com/tfc/nixpkgs/blob/tmux-test-driver/nixos/lib/test-driver/test-driver-tmux.py.

Before shooting at that goal, we agreed to first procure an idempotent refactoring of the python testing driver.

Since this is an independent improvement in code maintainability, this is submitted in advance for reivew and acceptance, while we continue working on a tmux driver.

Shamelessly adapted from https://github.com/tfc/nixpkgs/commit/eafc77c98fa7883d61b9de9629fa927690e4e837#diff-b0756a2bc95ebcb644596094becb6af4b26970f2f8ffbd9f760ff3ddc42a0aa7

###### Background:
- https://matrix.to/#/#nixpkgs-pr-125372:matrix.org &larr; please join for back channel talk on this PR
- #125372
- https://discourse.nixos.org/t/brainstorming-improve-nixos-test-vm-logging/13400
- /cc @nlewo @tfc @Synthetica9 @domenkozar @andir @flokli

###### Things done

- [x] tested if `mkTestDriver` builds (black, mypy, pylint)
- [x] tested with `nix build --impure --expr '((import ./. {}) { registry = "docker.io/gatehub"; }).runtime.nixos-k8s.driver' && ./result/bin/nixos-test-driver` (+ manually setting correct nixpkgs in the top level `flake.nix`) in [this `kubenix`'s test folder](https://github.com/blaggacao/kubenix/tree/806a3d759e10deb20266896fb36ce82fd7f6c4d8/tests)
   - `start_all()` et al.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125418
base-commit: e977f0f112ad2c0212526e84791c178db7830187

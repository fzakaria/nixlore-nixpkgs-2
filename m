From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate does not support features with spaces
Date: Tue, 16 Jun 2020 12:57:41 +0000
Message-ID: <90605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90605
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If a crate provides a feature with a space and it is enabled, the feature is incorrectly passed to the `rustc` command. Moreover `CARGO_FEATURE_*` is not set correctly.

**To Reproduce**
Steps to reproduce the behavior:
1. Add a feature with a space to: https://github.com/NixOS/nixpkgs/blob/cdc56bcc2bedb4f6aa025704bff2d80319082440/pkgs/build-support/rust/build-rust-crate/test/default.nix#L349
2. `nix-build -A buildRustCrateTests`

**Expected behavior**
A successful build with the right features enabled.

**Additional context**
Background: https://github.com/NixOS/nixpkgs/pull/90193

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: buildRustCrateTests
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90605

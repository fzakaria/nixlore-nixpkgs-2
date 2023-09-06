From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Wed, 06 Sep 2023 21:08:19 +0000
Message-ID: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `bootstrapFiles` in `pkgs/stdenv/linux/bootstrap-files` are not that current. Some of then come from 2019, some of them are more recent.

This causes various issues when newer packages (usually toolchains like `gcc`) fail to build against old tools.

A few recent examples:
- https://github.com/NixOS/nixpkgs/issues/253274: outdated `patchelf` does not understand 64-bit inodes (newer binary is fine)
- https://github.com/NixOS/nixpkgs/issues/208412: outdated `libgcc` does not provide basic atopic primitives needed by newer toolchain
- https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589179355: outdated `make` enforces serial build when freshed one whould Just Work

**Suggestion: update `bootstrapFiles` as part of the `NixOS` [release process](https://nixos.github.io/release-wiki/Release-Process.html) at least for the platforms supported by Hydra. That way we would get guaranteed 6 month cadence of updates.**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253713

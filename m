From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: Update Darwin bootstrap files
Date: Thu, 23 Mar 2023 12:31:06 +0000
Message-ID: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening a tracking issue for updating the [Darwin bootstrap files](https://github.com/NixOS/nixpkgs/blob/32d8946c86d0fb459bcfd4fca2593417d3a54d4c/pkgs/stdenv/darwin/default.nix#L9-L36) to document pending changes, and to see if/when we have enough reasons to perform an update.

The last update was in 2021 as part of #105026. I've been told updates to bootstrap-files are supposed to be rare, and there should be good rationale. Once we have that, plus some thumbs up from @NixOS/darwin-maintainers, we should be able to find help getting tarballs.nixos.org updated via [#infra:nixos.org](https://matrix.to/#/#infra:nixos.org).

Currently pending changes:

- #202347
  This PR changed the structure of the bootstrap files. Currently, there is the main bootstrap-tools archive, plus some separate executables required to unpack it (sh, bzip2, mkdir, cpio). The new structure is just an archive, and uses the builtin Nix support for `.nar.xz` unpacking. The PR contains more rationale, plus there's an [example commit](https://github.com/stephank/nixpkgs/commit/7be022c2f9e9a68c07cefb803612393d7b6849db).

- #166401
  Maybe(?) update LLVM and change arch flags for Apple Silicon.

- Anything else?

Reasons to delay:

- With only the first one above currently on `master`, the pending changes do not significantly affect the resulting stdenv.

Reasons to move forward:

- Maybe we want to resolve the discrepancy in structure (between the bootstrap-tools we build and the bootstrap-tools we fetch) before 23.05?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222717

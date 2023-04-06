From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv/linux: fix patchelf confusion
Date: Thu, 06 Apr 2023 05:26:07 +0000
Message-ID: <224945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224945
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage before `xgcc` creates the first compiled patchelf (i.e. not from bootstrapFiles).

The `xgcc` stage was inadvertently switching *back* to using the patchelf *from* the bootstrapFiles.

The first commit in this PR adds self-checking comments (assertions) to make it clear where each stage's patchelf comes from.

The second commit fixes the bug, and updates the self-checking comments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224945
base-commit: eed7f5c09151476273253923bd45868476595544

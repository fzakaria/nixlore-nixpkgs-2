From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uboot: restrict rpi kernel size patch to rpi uboot builds
Date: Sat, 19 Aug 2023 23:11:16 +0000
Message-ID: <250268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250268
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS maintains a uboot patch for the raspberry pi which enables larger kernels to be loaded. (background: [1,2])

Prior to this commit, this patch was applied to all callers of buildUBoot, regardless of whether it was relevant for that specific board. buildUBoot already accepts an argument `extraPatches' for board-specific patches, so use this mechanism to patch the raspberry pi uboot builds instead.

Without this change, passing a different `src' argument to buildUBoot (ie: pointing at upstream uboot or at a board-specific fork) becomes highly brittle as the patch will not usually apply cleanly.

[1]: github.com/NixOS/nixpkgs/pull/139825
[2]: github.com/NixOS/nixpkgs/issues/97064

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250268
base-commit: 615d20e7587198526df169994f564016e01184d4

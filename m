From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nodejs: explicitly disable __contentAddressed"
Date: Tue, 02 May 2023 20:12:52 +0000
Message-ID: <229538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229538
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#225264

This feature breaks cache.nixos.org caching when using nix version 2.3.16 because that version of nix assumes this is a regular environment variable that ends up in the .drv file and produces a different outpath. Since lib/minver.nix says 2.3 is the minimum required version, it is not reasonable to use features that don't work on that version.

cc @trofi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229538
base-commit: 658f507622bfbb6a26a2fbd484740e340181b04d

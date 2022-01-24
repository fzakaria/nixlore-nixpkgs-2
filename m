From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] irods: Don't use builtins.nixVersion
Date: Mon, 24 Jan 2022 14:38:05 +0000
Message-ID: <156527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156527
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The value of `builtins.nixVersion` should never be used except to bail out if it's too old. It causes the evaluation result to depend on the version of Nix, so e.g. the binary cache doesn't work.

Found when trying to use Nixpkgs as a regression test suite for Nix. This is the only package whose `nix-env` output differs between Nix versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156527
base-commit: e4768f2840bb1ef1c76bb477aa97ccc46d2c3f0a

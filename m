From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Thu, 16 Mar 2023 20:45:45 +0000
Message-ID: <221540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a script which lets you "do what Hydra does" using only `nix`.  See the comment at the top of the file for sample usage.

This script relies on `make -j` to run large numbers of `nix-instantiate`s in parallel.  You'll need to tune the `-j` value appropriately for your machine's core/memory balance.  On my 32-core opteron machines I find that -j64 keeps all the cores busy, using about 18GB of memory (~250MB per `nix-instance`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221540
base-commit: a497c17e3187b73f40c8f0bbabd125bddd41d9cc

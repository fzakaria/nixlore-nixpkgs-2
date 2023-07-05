From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP: element-desktop cross build issues
Date: Wed, 05 Jul 2023 15:34:24 +0000
Message-ID: <241710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241710
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

element-desktop fails to build with crosscompilation.

I fixed 2 problems (pkg-config invocation, as well as calling `fix_yarn_lock`), but it uncover two more problems.
* keytar haven't access to libsecret-1 via pkg-config (even if it correctly invoked)
* seshat unable to link with libsqlcipher.so (even if it detect correct aarch64-linux crosscoompiled library)

proper command for reproducing: `nix-build -A pkgsCross.aarch64-multiplatform.element-desktop`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241710
base-commit: 628b4a1fea104bc35dca5d6da5a47d8c3010a7fa

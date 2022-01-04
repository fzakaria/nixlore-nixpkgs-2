From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 06:31:52 +0000
Message-ID: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libredirect` currently fails to build on macOS machines. I've tried various combinations of BigSur and Monotery, it fails everywhere.

Our llvmPackages_13.clang doesn't seem to like being forced to create tiple arch files. So we'll resort to the system clang on darwin for now. This item is so fundamentally intwined with the impure state of the host system (dyld) over which we have no control, that I find this "hack" to be acceptable, while ugly.

/cc @thefloweringash @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153441
base-commit: 91068f2067a5e827dbd81fb322096bacf9aec7bc

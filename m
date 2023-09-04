From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add relase note
Date: Mon, 04 Sep 2023 12:44:20 +0000
Message-ID: <253261.patch.4d3b50cdf0c7@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261/commits/4d3b50cdf0c74532a69a42ca01248b5937f230f0
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 82dbe187d957f..959c758b71b36 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -311,3 +311,7 @@ The module update takes care of the new config syntax and the data itself (user
   `virtualisation.fileSystems."/".autoFormat = true;`.
 
 - The `electron` packages now places its application files in `$out/libexec/electron` instead of `$out/lib/electron`. Packages using electron-builder will fail to build and need to be adjusted by changing `lib` to `libexec`.
+
+- A new package set called `pkgsNative` was added, which provides access to host native binaries under cross compilation contexts. This adds more flexibility while writing expressions, such as doing lazy cross compilation (the practice of only cross compiling a subset of dependencies of a closure, to take better advantage of the cache).
+
+  In effect this cancels out the cross compilation entirely, so that `(import <nixpkgs> { localSystem.config = "aarch64-unknown-linux-gnu"; }).hello` is equal to `(import <nixpkgs> { localSystem.config = "x86_64-unknown-linux-gnu"; }).pkgsCross.aarch64-multiplatform.pkgsNative.hello`.

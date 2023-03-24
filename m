From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] build-support/rust: allow cross-compiling the sysroot
Date: Fri, 24 Mar 2023 05:45:43 +0000
Message-ID: <222846.patch.053781d41d76@nixpkgs.nixlore.dev>
In-Reply-To: <222846@nixpkgs.nixlore.dev>
References: <222846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222846/commits/053781d41d76ea924613a4d208fd66fd49d2105d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d1aafcdeb074c5ad8b6780f9474f9cced901388)
---
 pkgs/build-support/rust/build-rust-package/sysroot/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-package/sysroot/default.nix b/pkgs/build-support/rust/build-rust-package/sysroot/default.nix
index dc0f3e792cad..a6d53056d9c7 100644
--- a/pkgs/build-support/rust/build-rust-package/sysroot/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/sysroot/default.nix
@@ -29,4 +29,7 @@ in rustPlatform.buildRustPackage {
     host=${rust.toRustTarget stdenv.buildPlatform}
     cp -r $RUST_SYSROOT/lib/rustlib/$host $out
   '';
+
+  # allows support for cross-compilation
+  meta.platforms = lib.platforms.all;
 }

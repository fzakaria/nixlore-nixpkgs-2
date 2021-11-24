From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] build-support/rust/sysroot/src: Use `dont*` instead of phase list
Date: Wed, 24 Nov 2021 23:48:23 +0000
Message-ID: <147318.patch.5a709fd1f1b9@nixpkgs.nixlore.dev>
In-Reply-To: <147318@nixpkgs.nixlore.dev>
References: <147318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147318/commits/5a709fd1f1b9b02039a5f1b9b7f9a2ca204de7fe
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making this separate commit because the original was moved out just the
way it was done before.

(cherry picked from commit 05efb8ed913d5b0eee3736652fb91befc5e04233)
---
 pkgs/build-support/rust/sysroot/src.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/sysroot/src.nix b/pkgs/build-support/rust/sysroot/src.nix
index e741326bd0d4..3d11b62dd315 100644
--- a/pkgs/build-support/rust/sysroot/src.nix
+++ b/pkgs/build-support/rust/sysroot/src.nix
@@ -5,7 +5,11 @@
 stdenv.mkDerivation {
   name = "cargo-src";
   preferLocalBuild = true;
-  phases = [ "installPhase" ];
+
+  unpackPhase = "true";
+  dontConfigure = true;
+  dontBuild = true;
+
   installPhase = ''
     export RUSTC_SRC=${rustPlatform.rustLibSrc.override { }}
   ''

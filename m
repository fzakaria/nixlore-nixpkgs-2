From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] build-support/rust/sysroot/src: Use `dont*` instead of phase list
Date: Mon, 08 Nov 2021 20:42:42 +0000
Message-ID: <145107.patch.05efb8ed913d@nixpkgs.nixlore.dev>
In-Reply-To: <145107@nixpkgs.nixlore.dev>
References: <145107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145107/commits/05efb8ed913d5b0eee3736652fb91befc5e04233
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making this separate commit because the original was moved out just the
way it was done before.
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

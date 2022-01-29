From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "clippy: fix build (#152211)"
Date: Sat, 29 Jan 2022 15:46:55 +0000
Message-ID: <157295.patch.da583a3d0814@nixpkgs.nixlore.dev>
In-Reply-To: <157295@nixpkgs.nixlore.dev>
References: <157295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157295/commits/da583a3d0814bdaa88d0b398281f2c63b727f17e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aaff0d644f3e883dc738519c3d558dc6c6af18a1.

Reason: proper fix is now in master, see https://github.com/NixOS/nixpkgs/pull/152197
---
 pkgs/development/compilers/rust/clippy.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
index 7ebdaa474ad6..a3597e9febf7 100644
--- a/pkgs/development/compilers/rust/clippy.nix
+++ b/pkgs/development/compilers/rust/clippy.nix
@@ -20,10 +20,6 @@ rustPlatform.buildRustPackage {
   #   (/private/tmp/nix-build-clippy-1.36.0.drv-0/rustc-1.36.0-src/src/librustc_llvm)
   doCheck = false;
 
-  preBuild = ''
-    export CARGO_TARGET_DIR="$(pwd)/target"
-  '';
-
   preFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -add_rpath "${rustc}/lib" $out/bin/clippy-driver
   '';

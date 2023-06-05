From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cargo-workspaces: unset verifyCargoDeps
Date: Mon, 05 Jun 2023 18:36:17 +0000
Message-ID: <236130.patch.18a4f8fd6a3a@nixpkgs.nixlore.dev>
In-Reply-To: <236130@nixpkgs.nixlore.dev>
References: <236130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236130/commits/18a4f8fd6a3a77a4fee3747f41da1328e1134884
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-workspaces/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
index ed0eec126d8c..f473dc5a1279 100644
--- a/pkgs/development/tools/rust/cargo-workspaces/default.nix
+++ b/pkgs/development/tools/rust/cargo-workspaces/default.nix
@@ -5,7 +5,6 @@
 , openssl
 , zlib
 , stdenv
-, darwin
 , libssh2
 , libgit2
 , IOKit
@@ -25,7 +24,6 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoSha256 = "sha256-wUVNsUx7JS5icjxbz3CV1lNUvuuL+gTL2QzuE+030WU=";
-  verifyCargoDeps = true;
 
   # needed to get libssh2/libgit2 to link properly
   LIBGIT2_SYS_USE_PKG_CONFIG = true;

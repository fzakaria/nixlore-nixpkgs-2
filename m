From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: 0.14.2 -> 0.15.0
Date: Mon, 03 Jul 2023 10:23:52 +0000
Message-ID: <241253.patch.56066e3a6d07@nixpkgs.nixlore.dev>
In-Reply-To: <241253@nixpkgs.nixlore.dev>
References: <241253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241253/commits/56066e3a6d077857bee2ff3b53750fe32234e36c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/evcxr/evcxr/releases/tag/v0.15.0
---
 pkgs/development/interpreters/evcxr/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
index 36c2dfe6a566..5219992e26c4 100644
--- a/pkgs/development/interpreters/evcxr/default.nix
+++ b/pkgs/development/interpreters/evcxr/default.nix
@@ -3,16 +3,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "evcxr";
-  version = "0.14.2";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "evcxr";
     rev = "v${version}";
-    sha256 = "sha256-gREAtCh4jerqxhwNslXIXRMLkoj0RlhbIwQXbb8LVws=";
+    sha256 = "sha256-s8zM1vxEeJYcRek1rqUmrBfvB2zCAF3iLG8UVA7WABI=";
   };
 
-  cargoSha256 = "sha256-xuxWOVSUJVQvSDA5xhFBjdO/ODLA4fzEnzG9p0DRF2Q=";
+  cargoSha256 = "sha256-wMo5Fq6aMiE6kg8mZoz1T3KPwKSdJcej83MB+/GRM5w=";
 
   RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
 
@@ -25,10 +25,6 @@ rustPlatform.buildRustPackage rec {
     # * https://github.com/evcxr/evcxr/issues/294
     # * https://github.com/NixOS/nixpkgs/issues/229524
     "--skip=check_for_errors"
-
-    # test broken with rust 1.70
-    # * https://github.com/evcxr/evcxr/issues/295
-    "--skip=partially_inferred_variable_type"
   ];
 
   postInstall = let

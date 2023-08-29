From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuc: 1.1.6 -> 1.1.7
Date: Tue, 29 Aug 2023 01:45:10 +0000
Message-ID: <252066.patch.f80a6e17d34e@nixpkgs.nixlore.dev>
In-Reply-To: <252066@nixpkgs.nixlore.dev>
References: <252066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252066/commits/f80a6e17d34ea3b162c837623359651212b0c09a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fuc/add_missing_feature.patch | 11 -----------
 pkgs/tools/misc/fuc/default.nix               |  8 +++-----
 2 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/tools/misc/fuc/add_missing_feature.patch

diff --git a/pkgs/tools/misc/fuc/add_missing_feature.patch b/pkgs/tools/misc/fuc/add_missing_feature.patch
deleted file mode 100644
index c765dde014286..0000000000000
--- a/pkgs/tools/misc/fuc/add_missing_feature.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/cpz/src/main.rs b/cpz/src/main.rs
-index 4e7ce8d..0d0922d 100644
---- a/cpz/src/main.rs
-+++ b/cpz/src/main.rs
-@@ -1,5 +1,6 @@
- #![feature(once_cell)]
- #![feature(let_chains)]
-+#![feature(main_separator_str)]
- 
- use std::{
-     borrow::Cow,
diff --git a/pkgs/tools/misc/fuc/default.nix b/pkgs/tools/misc/fuc/default.nix
index 00d95add4f39a..33e34e2b63235 100644
--- a/pkgs/tools/misc/fuc/default.nix
+++ b/pkgs/tools/misc/fuc/default.nix
@@ -7,18 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "fuc";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "SUPERCILEX";
     repo = "fuc";
     rev = version;
-    hash = "sha256-kbEIZljIWs/GYOQ/XCBgWsBcEwm05bf7bZmAwq+eWXo=";
+    hash = "sha256-Ii0X2QGvUE+wDD7pKN3Mws4VqnwGJFdpjjv3oJRn/pY=";
   };
 
-  patches = [ ./add_missing_feature.patch ];
-
-  cargoHash = "sha256-AD3LdBMmyf6xM7sWUDxYZs3NltnAkEfAdxYLAbnRM4M=";
+  cargoHash = "sha256-08MQCKfkusnE9fuuJOlKeDESwmf8ajU7qMjujN2o5bU=";
 
   RUSTC_BOOTSTRAP = 1;
 

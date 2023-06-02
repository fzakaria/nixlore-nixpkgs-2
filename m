From: "Alexander Koval" <kovalidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update rye to 0.6.0
Date: Fri, 02 Jun 2023 16:02:07 +0000
Message-ID: <235615.patch.78c229b1a694@nixpkgs.nixlore.dev>
In-Reply-To: <235615@nixpkgs.nixlore.dev>
References: <235615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235615/commits/78c229b1a694ff992574943a591035cd23882fcb
X-GitHub-Login: anti-social
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rye/Cargo.lock         |  2 +-
 pkgs/development/tools/rye/default.nix        |  7 ++----
 .../tools/rye/offline-licenses.patch          | 25 -------------------
 3 files changed, 3 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/development/tools/rye/offline-licenses.patch

diff --git a/pkgs/development/tools/rye/Cargo.lock b/pkgs/development/tools/rye/Cargo.lock
index 4c207217f553..c528a5ec6094 100644
--- a/pkgs/development/tools/rye/Cargo.lock
+++ b/pkgs/development/tools/rye/Cargo.lock
@@ -1530,7 +1530,7 @@ dependencies = [
 
 [[package]]
 name = "rye"
-version = "0.5.0"
+version = "0.6.0"
 dependencies = [
  "age",
  "anyhow",
diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
index e89d41ef4ee2..b047c6c49e5f 100644
--- a/pkgs/development/tools/rye/default.nix
+++ b/pkgs/development/tools/rye/default.nix
@@ -11,14 +11,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rye";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchgit {
     url = "https://github.com/mitsuhiko/${pname}.git";
     rev = version;
     # One of the tests runs git command so we need .git directory there
     leaveDotGit = true;
-    sha256 = "lTE3UzmHzzRBxqLl5zngZyuF5KcCDGqxOGGUODhZAlA=";
+    sha256 = "llm4aqMfaVf3VbHudWjb9V2GFgJpP9S211Ui7xXdrAU=";
   };
 
   cargoLock = {
@@ -28,9 +28,6 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  # Remove the patch after the next update: https://github.com/mitsuhiko/rye/pull/275
-  patches = [ ./offline-licenses.patch ];
-
   env = {
     OPENSSL_NO_VENDOR = 1;
   };
diff --git a/pkgs/development/tools/rye/offline-licenses.patch b/pkgs/development/tools/rye/offline-licenses.patch
deleted file mode 100644
index 4fbb74b38e31..000000000000
--- a/pkgs/development/tools/rye/offline-licenses.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 57e23d8dd677578fb35032e88f6e23067cf10736 Mon Sep 17 00:00:00 2001
-From: Alexander Koval <kovalidis@gmail.com>
-Date: Wed, 31 May 2023 17:30:12 +0300
-Subject: [PATCH] Offline licences
-
----
- rye/Cargo.toml | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/rye/Cargo.toml b/rye/Cargo.toml
-index 13bf75e..bef3230 100644
---- a/rye/Cargo.toml
-+++ b/rye/Cargo.toml
-@@ -19,7 +19,7 @@ git-testament = "0.2.4"
- globset = "0.4.10"
- indicatif = "0.17.3"
- memchr = "2.5.0"
--license = "3.1.1"
-+license = { version = "3.1.1", features = ["offline"] }
- minijinja = { version = "0.31.1", features = ["json"] }
- nix = { version = "0.26.2", default-features = false, features = ["process"] }
- once_cell = "1.17.1"
--- 
-2.40.1
-

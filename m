From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noriskclient-launcher-unwrapped: 0.6.24 -> 0.6.31
Date: Sun, 13 Dec 2026 16:32:54 +0000
Message-ID: <601921.patch.eefabaea46d0@nixpkgs.nixlore.dev>
In-Reply-To: <601921@nixpkgs.nixlore.dev>
References: <601921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601921/commits/eefabaea46d07b6fa47f4da0fb471fd66dc5384f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://raw.githubusercontent.com/NoRiskClient/noriskclient-launcher/refs/tags/v0.6.31/changelogs/0.6.31.md

diff: https://github.com/NoRiskClient/noriskclient-launcher/compare/v0.6.24...v0.6.31
(cherry picked from commit 236b5bc87eb5ab0066d5cf2a522358c13cbcb9c6)
---
 .../java-from-path.patch                       | 10 +++++-----
 .../package.nix                                | 18 +++++++++---------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/java-from-path.patch b/pkgs/by-name/no/noriskclient-launcher-unwrapped/java-from-path.patch
index 3403c305ee2c..7d42e58ea278 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/java-from-path.patch
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/java-from-path.patch
@@ -1,16 +1,16 @@
 diff --git a/src-tauri/src/minecraft/downloads/java_download.rs b/src-tauri/src/minecraft/downloads/java_download.rs
-index 25ab9b2..d1af896 100644
+index 9f95ae44..4d3c33ef 100644
 --- a/src-tauri/src/minecraft/downloads/java_download.rs
 +++ b/src-tauri/src/minecraft/downloads/java_download.rs
-@@ -9,6 +9,7 @@ use flate2::read::GzDecoder;
+@@ -8,6 +8,7 @@ use async_zip::tokio::read::seek::ZipFileReader;
+ use flate2::read::GzDecoder;
  use futures::future::try_join_all;
  use log::{debug, error, info};
- use reqwest;
 +use std::env;
- use std::fs::File;
  use std::io::Cursor;
  use std::path::PathBuf;
-@@ -526,6 +527,21 @@ impl JavaDownloadService {
+ use tar::Archive;
+@@ -518,6 +519,21 @@ impl JavaDownloadService {
              ],
          };
  
diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 776d6dbbbe06..57e1922a08a6 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -12,24 +12,25 @@
   openssl,
   pkg-config,
   rustPlatform,
+  sqlite,
   webkitgtk_4_1,
   yarnConfigHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "noriskclient-launcher-unwrapped";
-  version = "0.6.24";
+  version = "0.6.31";
 
   src = fetchFromGitHub {
     owner = "NoRiskClient";
     repo = "noriskclient-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X0j5cWAIMdpLSUSDAUx7oSJ42xvRLL1PY8JK9i4wGhA=";
+    hash = "sha256-nT7pShX4EO6n/RMbE8LRDAWLzLQzGf/9N3EoSNwHSTc=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-VWl6YqTiBRz85GICFKGwDZRBcITGQdWE7EUzW58wHdY=";
+    hash = "sha256-qXAorelPZzL4nqY3of54Mna69J8aULOVLc0vMkd7vfU=";
   };
 
   patches = [
@@ -45,16 +46,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
   '';
 
-  cargoHash = "sha256-dwGJKLO+3i5FUgv+Huu1ZD/hFg/KdyWofApwkIDFD1I=";
+  cargoHash = "sha256-/5WBWzz8PQb5HMJsaybpbeoMUjAomlgivoIsLHxxJ2A=";
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  checkFlags = [
-    # test fails to find correct function
-    "--skip=utils::string_utils::safe_truncate"
-  ];
-
   nativeBuildInputs = [
     cargo-tauri.hook
     desktop-file-utils
@@ -68,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk3
     libayatana-appindicator
     openssl
+    sqlite
     webkitgtk_4_1
   ];
 
@@ -80,6 +77,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         $out/share/applications/NoRisk\ Launcher.desktop
   '';
 
+  # Tests will fail to link and will error on a lot of undefined symbols.
+  doCheck = false;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {

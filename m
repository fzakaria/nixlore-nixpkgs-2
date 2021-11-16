From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: 0.23.1 -> 0.24.0
Date: Tue, 16 Nov 2021 16:54:46 +0000
Message-ID: <146273.patch.56331b29444c@nixpkgs.nixlore.dev>
In-Reply-To: <146273@nixpkgs.nixlore.dev>
References: <146273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146273/commits/56331b29444c660d2adf348b655ef74497452159
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix   |  7 ++--
 .../meilisearch/remove-default-feature.patch  | 34 +++++++++++++++++--
 2 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 9165a4713d4e..ba75eafeaa8f 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -7,7 +7,7 @@
 , Foundation
 }:
 
-let version = "0.23.1";
+let version = "0.24.0";
 in
 rustPlatform.buildRustPackage {
   pname = "meilisearch";
@@ -16,14 +16,15 @@ rustPlatform.buildRustPackage {
     owner = "meilisearch";
     repo = "MeiliSearch";
     rev = "v${version}";
-    sha256 = "sha256-4F7noByC9ZgqYwPfkm8VE15QU2jbBvUAH4Idxa+J+Aw=";
+    sha256 = "sha256-0peKFNB/w8FDowiRo3v/dakxUSPnKbZi0ZA5ALoEzHQ=";
   };
+  cargoSha256 = "sha256-U9bIXDtE71vydfSyZDznQrRsYYny/jXo97gb2CAoXy4=";
   cargoPatches = [
     # feature mini-dashboard tries to download a file from the internet
     # feature analitycs should be opt-in
     ./remove-default-feature.patch
   ];
-  cargoSha256 = "sha256-dz+1IQZRSeMEagI2dnOtR3A8prg4UZ2Om0pd1BUhuhE=";
+  cargoBuildFlags = [ "--no-default-features" ];
   buildInputs = lib.optionals stdenv.isDarwin [ Security DiskArbitration Foundation ];
   meta = with lib; {
     description = "Powerful, fast, and an easy to use search engine ";
diff --git a/pkgs/servers/search/meilisearch/remove-default-feature.patch b/pkgs/servers/search/meilisearch/remove-default-feature.patch
index 667d7e5eee33..c3271faf7d88 100644
--- a/pkgs/servers/search/meilisearch/remove-default-feature.patch
+++ b/pkgs/servers/search/meilisearch/remove-default-feature.patch
@@ -1,13 +1,41 @@
 diff --git a/meilisearch-http/Cargo.toml b/meilisearch-http/Cargo.toml
-index de418cd4..ecc78d6f 100644
+index aab32113..8e48ad41 100644
 --- a/meilisearch-http/Cargo.toml
 +++ b/meilisearch-http/Cargo.toml
-@@ -92,7 +92,7 @@ mini-dashboard = [
+@@ -1,10 +1,11 @@
+ [package]
+ authors = ["Quentin de Quelen <quentin@dequelen.me>", "Clément Renault <clement@meilisearch.com>"]
+ description = "MeiliSearch HTTP server"
+-edition = "2018"
++edition = "2021"
+ license = "MIT"
+ name = "meilisearch-http"
+ version = "0.24.0"
++resolver = "2"
+ 
+ [[bin]]
+ name = "meilisearch"
+@@ -92,7 +93,7 @@ mini-dashboard = [
      "zip",
  ]
- analytics = ["whoami", "reqwest"]
+ analytics = ["segment"]
 -default = ["analytics", "mini-dashboard"]
 +default = []
  
  [target.'cfg(target_os = "linux")'.dependencies]
  tikv-jemallocator = "0.4.1"
+diff --git a/meilisearch-http/build.rs b/meilisearch-http/build.rs
+index 41f429ba..eedf113c 100644
+--- a/meilisearch-http/build.rs
++++ b/meilisearch-http/build.rs
+@@ -1,10 +1,6 @@
+ use vergen::{vergen, Config};
+ 
+ fn main() {
+-    if let Err(e) = vergen(Config::default()) {
+-        println!("cargo:warning=vergen: {}", e);
+-    }
+-
+     #[cfg(feature = "mini-dashboard")]
+     mini_dashboard::setup_mini_dashboard().expect("Could not load the mini-dashboard assets");
+ }

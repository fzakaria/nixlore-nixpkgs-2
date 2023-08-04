From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtz: 0.4.2 -> 0.5.3
Date: Fri, 04 Aug 2023 21:32:47 +0000
Message-ID: <247226.patch.27b6d3ade02e@nixpkgs.nixlore.dev>
In-Reply-To: <247226@nixpkgs.nixlore.dev>
References: <247226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247226/commits/27b6d3ade02e6da153a79534940c80839ccb4e87
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twitchax/rtz/compare/v0.4.2...v0.5.3

Changelog: https://github.com/twitchax/rtz/releases/tag/v0.5.3
---
 pkgs/tools/misc/rtz/Cargo.lock  | 26 +++++++++++++++++++++-----
 pkgs/tools/misc/rtz/default.nix |  4 ++--
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/rtz/Cargo.lock b/pkgs/tools/misc/rtz/Cargo.lock
index d754478f9871..80d76ab214d0 100644
--- a/pkgs/tools/misc/rtz/Cargo.lock
+++ b/pkgs/tools/misc/rtz/Cargo.lock
@@ -252,9 +252,18 @@ name = "bincode"
 version = "2.0.0-rc.3"
 source = "git+https://github.com/bincode-org/bincode.git#224e41274b089e3833a3533459f5c5758c43ab2c"
 dependencies = [
+ "bincode_derive",
  "serde",
 ]
 
+[[package]]
+name = "bincode_derive"
+version = "2.0.0-rc.3"
+source = "git+https://github.com/bincode-org/bincode.git#224e41274b089e3833a3533459f5c5758c43ab2c"
+dependencies = [
+ "virtue",
+]
+
 [[package]]
 name = "bitflags"
 version = "1.3.2"
@@ -2249,7 +2258,7 @@ dependencies = [
 
 [[package]]
 name = "rtz"
-version = "0.4.2"
+version = "0.5.3"
 dependencies = [
  "anyhow",
  "async-trait",
@@ -2281,20 +2290,19 @@ dependencies = [
  "wasm-bindgen",
  "wasm-bindgen-futures",
  "wee_alloc",
+ "zip",
 ]
 
 [[package]]
 name = "rtz-build"
-version = "0.2.3"
+version = "0.2.6"
 dependencies = [
- "reqwest",
  "rtz-core",
- "zip",
 ]
 
 [[package]]
 name = "rtz-core"
-version = "0.1.1"
+version = "0.1.4"
 dependencies = [
  "anyhow",
  "bincode",
@@ -2303,8 +2311,10 @@ dependencies = [
  "geojson",
  "pretty_assertions",
  "rayon",
+ "reqwest",
  "serde",
  "serde_json",
+ "zip",
 ]
 
 [[package]]
@@ -3111,6 +3121,12 @@ version = "0.9.4"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "49874b5167b65d7193b8aba1567f5c7d93d001cafc34600cee003eda787e483f"
 
+[[package]]
+name = "virtue"
+version = "0.0.14"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b522f715ead3537dc57c9907899a08e461a8f1e87fc8414a4a89bbd9854289ff"
+
 [[package]]
 name = "want"
 version = "0.3.1"
diff --git a/pkgs/tools/misc/rtz/default.nix b/pkgs/tools/misc/rtz/default.nix
index c4802b803422..7ae6525e5b64 100644
--- a/pkgs/tools/misc/rtz/default.nix
+++ b/pkgs/tools/misc/rtz/default.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rtz";
-  version = "0.4.2";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "twitchax";
     repo = "rtz";
     rev = "v${version}";
-    hash = "sha256-hxRZhUSmocHQJqrWVjT6af5zTM6KKCv4GycWlO1T6qM=";
+    hash = "sha256-cc5yGZ4zHB9V//ywvKv9qgKGDpKotzkJKbfwv1rK2tM=";
   };
 
   cargoLock = {

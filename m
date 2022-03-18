From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: 0.23.1 -> 0.26.1
Date: Fri, 18 Mar 2022 03:24:41 +0000
Message-ID: <164665.patch.99920d539c6b@nixpkgs.nixlore.dev>
In-Reply-To: <164665@nixpkgs.nixlore.dev>
References: <164665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164665/commits/99920d539c6b7a43507a92550769048e08826766
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix        | 14 +++++++++-----
 .../meilisearch/remove-default-feature.patch       | 13 -------------
 .../meilisearch/remove_default_features.patch      | 13 +++++++++++++
 3 files changed, 22 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/servers/search/meilisearch/remove-default-feature.patch
 create mode 100644 pkgs/servers/search/meilisearch/remove_default_features.patch

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 9165a4713d4e..0a596f6bc7ab 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -7,7 +7,7 @@
 , Foundation
 }:
 
-let version = "0.23.1";
+let version = "0.26.1";
 in
 rustPlatform.buildRustPackage {
   pname = "meilisearch";
@@ -16,15 +16,19 @@ rustPlatform.buildRustPackage {
     owner = "meilisearch";
     repo = "MeiliSearch";
     rev = "v${version}";
-    sha256 = "sha256-4F7noByC9ZgqYwPfkm8VE15QU2jbBvUAH4Idxa+J+Aw=";
+    sha256 = "sha256-PF4lWI0M8ohC/qO+mWziXlM62AykT1egeA029IpOLiE=";
   };
-  cargoPatches = [
+
+   cargoPatches = [
     # feature mini-dashboard tries to download a file from the internet
     # feature analitycs should be opt-in
-    ./remove-default-feature.patch
+    ./remove_default_features.patch
   ];
-  cargoSha256 = "sha256-dz+1IQZRSeMEagI2dnOtR3A8prg4UZ2Om0pd1BUhuhE=";
+
+  cargoSha256 = "sha256-/mOyYC1HdRugBjRWyZ/zpOllgsyEAlpBl9lPOP7BHuk=";
+
   buildInputs = lib.optionals stdenv.isDarwin [ Security DiskArbitration Foundation ];
+
   meta = with lib; {
     description = "Powerful, fast, and an easy to use search engine ";
     homepage = "https://docs.meilisearch.com/";
diff --git a/pkgs/servers/search/meilisearch/remove-default-feature.patch b/pkgs/servers/search/meilisearch/remove-default-feature.patch
deleted file mode 100644
index 667d7e5eee33..000000000000
--- a/pkgs/servers/search/meilisearch/remove-default-feature.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/meilisearch-http/Cargo.toml b/meilisearch-http/Cargo.toml
-index de418cd4..ecc78d6f 100644
---- a/meilisearch-http/Cargo.toml
-+++ b/meilisearch-http/Cargo.toml
-@@ -92,7 +92,7 @@ mini-dashboard = [
-     "zip",
- ]
- analytics = ["whoami", "reqwest"]
--default = ["analytics", "mini-dashboard"]
-+default = []
- 
- [target.'cfg(target_os = "linux")'.dependencies]
- tikv-jemallocator = "0.4.1"
diff --git a/pkgs/servers/search/meilisearch/remove_default_features.patch b/pkgs/servers/search/meilisearch/remove_default_features.patch
new file mode 100644
index 000000000000..5c02ec6518db
--- /dev/null
+++ b/pkgs/servers/search/meilisearch/remove_default_features.patch
@@ -0,0 +1,13 @@
+diff --git a/meilisearch-http/Cargo.toml b/meilisearch-http/Cargo.toml
+index 65f71bbf..3ae4fc08 100644
+--- a/meilisearch-http/Cargo.toml
++++ b/meilisearch-http/Cargo.toml
+@@ -100,7 +100,7 @@ mini-dashboard = [
+     "zip",
+ ]
+ analytics = ["segment"]
+-default = ["analytics", "mini-dashboard"]
++default = []
+ 
+ [target.'cfg(target_os = "linux")'.dependencies]
+ tikv-jemallocator = "0.4.1"

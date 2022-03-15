From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: 0.23.0 -> 0.26.0
Date: Tue, 15 Mar 2022 01:58:14 +0000
Message-ID: <164188.patch.e1f95a23a500@nixpkgs.nixlore.dev>
In-Reply-To: <164188@nixpkgs.nixlore.dev>
References: <164188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164188/commits/e1f95a23a500f4732ba9a5c72cb871884cc38be3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/default.nix         | 13 +++++--------
 .../search/meilisearch/remove-default-feature.patch | 13 -------------
 2 files changed, 5 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/servers/search/meilisearch/remove-default-feature.patch

diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
index 9165a4713d4e..d73442c21db3 100644
--- a/pkgs/servers/search/meilisearch/default.nix
+++ b/pkgs/servers/search/meilisearch/default.nix
@@ -7,7 +7,7 @@
 , Foundation
 }:
 
-let version = "0.23.1";
+let version = "0.26.0";
 in
 rustPlatform.buildRustPackage {
   pname = "meilisearch";
@@ -16,14 +16,11 @@ rustPlatform.buildRustPackage {
     owner = "meilisearch";
     repo = "MeiliSearch";
     rev = "v${version}";
-    sha256 = "sha256-4F7noByC9ZgqYwPfkm8VE15QU2jbBvUAH4Idxa+J+Aw=";
+    sha256 = "sha256-APqB1y+sf+ZlLmOhay6pTl2lxQPlEAAwJK5l6yc90FM=";
   };
-  cargoPatches = [
-    # feature mini-dashboard tries to download a file from the internet
-    # feature analitycs should be opt-in
-    ./remove-default-feature.patch
-  ];
-  cargoSha256 = "sha256-dz+1IQZRSeMEagI2dnOtR3A8prg4UZ2Om0pd1BUhuhE=";
+  cargoSha256 = "sha256-oH9vXaLm4uIkagPj2FoHD0cQF+hCvbLb/aDbDu4AsmI=";
+  # default features include tracking and a dashboard that downloads a binary off the internet
+  cargoBuildNoDefaultFeatures = true;
   buildInputs = lib.optionals stdenv.isDarwin [ Security DiskArbitration Foundation ];
   meta = with lib; {
     description = "Powerful, fast, and an easy to use search engine ";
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

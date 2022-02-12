From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] duckdb: build extensions
Date: Sat, 12 Feb 2022 12:12:33 +0000
Message-ID: <159526.patch.d2c3c33f7b42@nixpkgs.nixlore.dev>
In-Reply-To: <159526@nixpkgs.nixlore.dev>
References: <159526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159526/commits/d2c3c33f7b42a47f56576a85710f9d0d2c57d8a8
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 4925f11e5596..5613f48c6845 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -15,7 +15,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-F5YOqDeY3rgcnuu5SNqOfUxhsaXgqvdJZTnD1unI0tc=";
   };
 
+  cmakeFlags = [
+    "-DBUILD_FTS_EXTENSION=1"
+    "-DBUILD_HTTPFS_EXTENSION=1"
+    "-DBUILD_ICU_EXTENSION=1"
+    "-DBUILD_REST_EXTENSION=1"
+    "-DBUILD_TPCDS_EXTENSION=1"
+    "-DBUILD_TPCH_EXTENSION=1"
+    "-DBUILD_VISUALIZER_EXTENSION=1"
+  ];
   nativeBuildInputs = [ cmake ninja ];
+  buildInputs = [ openssl ];
 
   meta = with lib; {
     homepage = "https://github.com/duckdb/duckdb";

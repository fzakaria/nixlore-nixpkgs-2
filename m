From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] duckdb: run unit tests
Date: Sun, 01 May 2022 14:21:41 +0000
Message-ID: <171142.patch.72698b35cec5@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142/commits/72698b35cec5ef8c00dd049df7970db4b43cadd1
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index d8cae867f4f2..2041a14bfcc5 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -47,6 +47,22 @@ stdenv.mkDerivation rec {
     "-DJDBC_DRIVER=${enableFeature withJdbc}"
   ];
 
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $PWD/test/unittest \
+      'exclude:[test_slow]' \
+      'exclude:*test_slow' \
+      exclude:test/sql/copy/csv/test_csv_remote.test \
+      exclude:test/sql/copy/parquet/test_parquet_remote.test \
+      exclude:test/common/test_cast_hugeint.test \
+      exclude:'Test file buffers for reading/writing to file'
+
+    runHook postInstallCheck
+  '';
+
   nativeBuildInputs = [ cmake ninja ];
   buildInputs = lib.optionals withHttpFs [ openssl ]
     ++ lib.optionals withJdbc [ openjdk11 ]

From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] duckdb: skip kurtosis and skewness tests on aarch64
Date: Sun, 01 May 2022 14:21:42 +0000
Message-ID: <171142.patch.2b88803ac9d4@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142/commits/2b88803ac9d442e8de92950228e9f23c0adc51d2
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 2041a14bfcc5..ffec2e9ea35a 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -49,19 +49,28 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
 
-  installCheckPhase = ''
-    runHook preInstallCheck
+  installCheckPhase =
+    let
+      excludes = map (pattern: "exclude:'${pattern}'") [
+        "*test_slow"
+        "Test file buffers for reading/writing to file"
+        "[test_slow]"
+        "test/common/test_cast_hugeint.test"
+        "test/sql/copy/csv/test_csv_remote.test"
+        "test/sql/copy/parquet/test_parquet_remote.test"
+      ] ++ lib.optionals stdenv.isAarch64 [
+        "test/sql/aggregate/aggregates/test_kurtosis.test"
+        "test/sql/aggregate/aggregates/test_skewness.test"
+        "test/sql/function/list/aggregates/skewness.test"
+      ];
+    in
+    ''
+      runHook preInstallCheck
 
-    $PWD/test/unittest \
-      'exclude:[test_slow]' \
-      'exclude:*test_slow' \
-      exclude:test/sql/copy/csv/test_csv_remote.test \
-      exclude:test/sql/copy/parquet/test_parquet_remote.test \
-      exclude:test/common/test_cast_hugeint.test \
-      exclude:'Test file buffers for reading/writing to file'
+      $PWD/test/unittest ${toString excludes}
 
-    runHook postInstallCheck
-  '';
+      runHook postInstallCheck
+    '';
 
   nativeBuildInputs = [ cmake ninja ];
   buildInputs = lib.optionals withHttpFs [ openssl ]

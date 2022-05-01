From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] duckdb: concat with space separator explicitly
Date: Sun, 01 May 2022 14:21:44 +0000
Message-ID: <171142.patch.da664a14400b@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142/commits/da664a14400bcc97cbd7807f1d8132798b840e94
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index 1969385cd02c..b128ed709452 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     ''
       runHook preInstallCheck
 
-      $PWD/test/unittest ${toString excludes}
+      $PWD/test/unittest ${lib.concatStringsSep " " excludes}
 
       runHook postInstallCheck
     '';

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlboiler: refactor
Date: Sat, 15 Apr 2023 11:40:39 +0000
Message-ID: <226268.patch.0bac154c969c@nixpkgs.nixlore.dev>
In-Reply-To: <226268@nixpkgs.nixlore.dev>
References: <226268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226268/commits/0bac154c969c7f65434e8106db513f1cc2a5a400
X-GitHub-Login: mrityunjaygr8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sqlboiler/default.nix | 30 ++++++++++++++------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/sqlboiler/default.nix b/pkgs/development/tools/sqlboiler/default.nix
index 491700ab3764..c3026d072498 100644
--- a/pkgs/development/tools/sqlboiler/default.nix
+++ b/pkgs/development/tools/sqlboiler/default.nix
@@ -1,4 +1,7 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
 
 buildGoModule rec {
   pname = "sqlboiler";
@@ -7,22 +10,33 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "volatiletech";
     repo = "sqlboiler";
-    rev = "v${version}";
-    sha256 = "sha256-d3SML1cm+daYU5dEuwSXSsKwsJHxGuOEbwCvYfsMcFI=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-d3SML1cm+daYU5dEuwSXSsKwsJHxGuOEbwCvYfsMcFI=";
   };
 
-  vendorSha256 = "sha256-/z5l+tgQuYBZ0A99A8CoTuqTSfnM52R43ppFrooRgOM=";
+  vendorHash = "sha256-/z5l+tgQuYBZ0A99A8CoTuqTSfnM52R43ppFrooRgOM=";
 
-  tags = [ "mysql" "go" "golang" "postgres" "orm" "database" "postgresql" "mssql" "sqlite3" "sqlboiler" ];
+  tags = [
+    "mysql"
+    "go"
+    "golang"
+    "postgres"
+    "orm"
+    "database"
+    "postgresql"
+    "mssql"
+    "sqlite3"
+    "sqlboiler"
+  ];
 
   doCheck = false;
 
-
   meta = with lib; {
+    description = "Generate a Go ORM tailored to your database schema";
     homepage = "https://github.com/volatiletech/sqlboiler";
-    description = "Generate a Go ORM tailored to your database schema.";
-    maintainers = with maintainers; [ mrityunjaygr8 ];
+    changelog = "https://github.com/volatiletech/sqlboiler/releases/tag/v${version}";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ mrityunjaygr8 ];
     mainProgram = "sqlboiler";
   };
 }

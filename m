From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] phpExtensions.sqlsrv: Move to separate directory
Date: Mon, 12 Oct 2020 15:36:23 +0000
Message-ID: <100341.patch.a004e2ca688a@nixpkgs.nixlore.dev>
In-Reply-To: <100341@nixpkgs.nixlore.dev>
References: <100341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100341/commits/a004e2ca688ae66b2e7762f9907bfa50d1b191a9
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/sqlsrv/default.nix | 16 ++++++++++++++++
 pkgs/top-level/php-packages.nix                  | 11 +----------
 2 files changed, 17 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/php-packages/sqlsrv/default.nix

diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
new file mode 100644
index 000000000000..341152277cae
--- /dev/null
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -0,0 +1,16 @@
+{ buildPecl, lib, pkgs }:
+
+buildPecl {
+  pname = "sqlsrv";
+
+  version = "5.8.1";
+  sha256 = "0c9a6ghch2537vi0274vx0mn6nb1xg2qv7nprnf3xdfqi5ww1i9r";
+
+  buildInputs = [
+    pkgs.unixODBC
+  ] ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [
+    pkgs.libiconv
+  ];
+
+  meta.maintainers = lib.teams.php.members;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index a46589288590..ab5d4234000e 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -134,16 +134,7 @@ in
 
     redis = callPackage ../development/php-packages/redis { };
 
-    sqlsrv = buildPecl {
-      version = "5.8.1";
-      pname = "sqlsrv";
-
-      sha256 = "0c9a6ghch2537vi0274vx0mn6nb1xg2qv7nprnf3xdfqi5ww1i9r";
-
-      buildInputs = [ pkgs.unixODBC ] ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [ pkgs.libiconv ];
-
-      meta.maintainers = lib.teams.php.members;
-    };
+    sqlsrv = callPackage ../development/php-packages/sqlsrv { };
 
     v8 = buildPecl {
       version = "0.2.2";

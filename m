From: "akoppela" <akoppela@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] PHP: Added SSH2 extension.
Date: Mon, 14 Dec 2020 02:37:13 +0000
Message-ID: <106867.patch.cf3b04825b89@nixpkgs.nixlore.dev>
In-Reply-To: <106867@nixpkgs.nixlore.dev>
References: <106867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106867/commits/cf3b04825b894e1dbf9d2b4caef45bfedf18fa16
X-GitHub-Login: akoppela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/ssh2/default.nix | 13 +++++++++++++
 pkgs/top-level/php-packages.nix                |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/php-packages/ssh2/default.nix

diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
new file mode 100644
index 000000000000..c4b3f93b5985
--- /dev/null
+++ b/pkgs/development/php-packages/ssh2/default.nix
@@ -0,0 +1,13 @@
+{ buildPecl, lib, pkgs }:
+
+buildPecl {
+  pname = "ssh2";
+
+  version = "1.2";
+  sha256 = "0afrxi69jzapvhafrwk2c0bn0672065bdzqhn3vr4mjmbdgj17vz";
+
+  buildInputs = [ pkgs.libssh2 ];
+  configureFlags = [ "--with-ssh2=${pkgs.libssh2.dev}" ];
+
+  meta.maintainers = lib.teams.php.members;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d5bebb9bd847..14989ac7c3be 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -133,6 +133,8 @@ in
 
     sqlsrv = callPackage ../development/php-packages/sqlsrv { };
 
+    ssh2 = callPackage ../development/php-packages/ssh2 { };
+
     v8 = buildPecl {
       version = "0.2.2";
       pname = "v8";

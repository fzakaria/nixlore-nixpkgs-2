From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] phpExtensions.apcu_bc: Move to separate directory
Date: Mon, 12 Oct 2020 15:36:04 +0000
Message-ID: <100341.patch.bf5ca6bbf382@nixpkgs.nixlore.dev>
In-Reply-To: <100341@nixpkgs.nixlore.dev>
References: <100341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100341/commits/bf5ca6bbf382d2dbb7f98ae5ba4238e5e5c884d9
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/apcu_bc/default.nix          | 18 ++++++++++++++++++
 pkgs/top-level/php-packages.nix               | 19 +------------------
 2 files changed, 19 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/php-packages/apcu_bc/default.nix

diff --git a/pkgs/development/php-packages/apcu_bc/default.nix b/pkgs/development/php-packages/apcu_bc/default.nix
new file mode 100644
index 000000000000..132a25a2df4c
--- /dev/null
+++ b/pkgs/development/php-packages/apcu_bc/default.nix
@@ -0,0 +1,18 @@
+{ buildPecl, lib, pcre', php }:
+
+buildPecl {
+  pname = "apcu_bc";
+
+  version = "1.0.5";
+  sha256 = "0ma00syhk2ps9k9p02jz7rii6x3i2p986il23703zz5npd6y9n20";
+
+  peclDeps = [ php.extensions.apcu ];
+
+  buildInputs = [ pcre' ];
+
+  postInstall = ''
+    mv $out/lib/php/extensions/apc.so $out/lib/php/extensions/apcu_bc.so
+  '';
+
+  meta.maintainers = lib.teams.php.members;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0627c6bbbdd9..f0f0f60e4ebc 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -64,24 +64,7 @@ in
   extensions = {
     apcu = callPackage ../development/php-packages/apcu { };
 
-    apcu_bc = buildPecl {
-      version = "1.0.5";
-      pname = "apcu_bc";
-
-      sha256 = "0ma00syhk2ps9k9p02jz7rii6x3i2p986il23703zz5npd6y9n20";
-
-      peclDeps = [ php.extensions.apcu ];
-
-      buildInputs = [
-        pcre'
-      ];
-
-      postInstall = ''
-        mv $out/lib/php/extensions/apc.so $out/lib/php/extensions/apcu_bc.so
-      '';
-
-      meta.maintainers = lib.teams.php.members;
-    };
+    apcu_bc = callPackage ../development/php-packages/apcu_bc { };
 
     ast = buildPecl {
       version = "1.0.5";

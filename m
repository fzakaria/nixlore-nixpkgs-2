From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] phpExtensions.yaml: Move to separate directory
Date: Mon, 12 Oct 2020 15:36:25 +0000
Message-ID: <100341.patch.6d0abdd9c123@nixpkgs.nixlore.dev>
In-Reply-To: <100341@nixpkgs.nixlore.dev>
References: <100341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100341/commits/6d0abdd9c123b9f588eee6da56dadf6414e0ba1e
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/yaml/default.nix | 14 ++++++++++++++
 pkgs/top-level/php-packages.nix                | 15 +--------------
 2 files changed, 15 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/php-packages/yaml/default.nix

diff --git a/pkgs/development/php-packages/yaml/default.nix b/pkgs/development/php-packages/yaml/default.nix
new file mode 100644
index 000000000000..8ce5c34757fc
--- /dev/null
+++ b/pkgs/development/php-packages/yaml/default.nix
@@ -0,0 +1,14 @@
+{ buildPecl, lib, pkgs }:
+
+buildPecl {
+  pname = "yaml";
+
+  version = "2.0.4";
+  sha256 = "1036zhc5yskdfymyk8jhwc34kvkvsn5kaf50336153v4dqwb11lp";
+
+  configureFlags = [ "--with-yaml=${pkgs.libyaml}" ];
+
+  nativeBuildInputs = [ pkgs.pkgconfig ];
+
+  meta.maintainers = lib.teams.php.members;
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 77d5c279fbee..dee3200391b4 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -164,20 +164,7 @@ in
 
     xdebug = callPackage ../development/php-packages/xdebug { };
 
-    yaml = buildPecl {
-      version = "2.0.4";
-      pname = "yaml";
-
-      sha256 = "1036zhc5yskdfymyk8jhwc34kvkvsn5kaf50336153v4dqwb11lp";
-
-      configureFlags = [
-        "--with-yaml=${pkgs.libyaml}"
-      ];
-
-      nativeBuildInputs = [ pkgs.pkgconfig ];
-
-      meta.maintainers = lib.teams.php.members;
-    };
+    yaml = callPackage ../development/php-packages/yaml { };
 
     zmq = buildPecl {
       version = "1.1.3";

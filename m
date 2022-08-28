From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.extensions.inotify: init at 3.0.0
Date: Sun, 28 Aug 2022 13:26:09 +0000
Message-ID: <188630.patch.51228d186f47@nixpkgs.nixlore.dev>
In-Reply-To: <188630@nixpkgs.nixlore.dev>
References: <188630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188630/commits/51228d186f47fcba643eaa16dcbc45a4e1daee93
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pecl.php.net/package/inotify
---
 .../php-packages/inotify/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/php-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/php-packages/inotify/default.nix

diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
new file mode 100644
index 000000000000..28270a2510c4
--- /dev/null
+++ b/pkgs/development/php-packages/inotify/default.nix
@@ -0,0 +1,21 @@
+{ buildPecl
+, lib
+, stdenv
+}:
+
+buildPecl {
+  pname = "inotify";
+
+  version = "3.0.0";
+  sha256 = "sha256-xxt4ZEwBFVecx5T1jnhEFEF1HXgEC52dGiI9Ppwtcj0=";
+
+  doCheck = true;
+
+  meta = with lib; {
+    broken = stdenv.isDarwin; # no inotify support
+    description = "Inotify bindings for PHP";
+    license = licenses.php301;
+    homepage = "https://github.com/arnaud-lb/php-inotify";
+    maintainers = teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ce3af252abc7..870a71e7bf29 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -216,6 +216,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     imagick = callPackage ../development/php-packages/imagick { };
 
+    inotify = callPackage ../development/php-packages/inotify { };
+
     mailparse = callPackage ../development/php-packages/mailparse { };
 
     maxminddb = callPackage ../development/php-packages/maxminddb { };

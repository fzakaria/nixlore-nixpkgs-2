From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] autoconf: patch to work with uutils-coreutils
Date: Sun, 14 Mar 2021 02:54:43 +0000
Message-ID: <116274.patch.ba74a62a7c5e@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274/commits/ba74a62a7c5e4ea7733023e196e1e6ce42171274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autoconf/default.nix   |  4 ++++
 .../tools/misc/autoconf/uutils-mkdirp.patch        | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/tools/misc/autoconf/uutils-mkdirp.patch

diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 6eac0fd18393..ecee7caf8c6f 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-uohcExlXjWyU1G6bDc60AUyq/iSQ5Deg28o/JwoiP1o=";
   };
 
+  patches = [
+    ./uutils-mkdirp.patch
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [
     m4
diff --git a/pkgs/development/tools/misc/autoconf/uutils-mkdirp.patch b/pkgs/development/tools/misc/autoconf/uutils-mkdirp.patch
new file mode 100644
index 000000000000..caecc81d6cb1
--- /dev/null
+++ b/pkgs/development/tools/misc/autoconf/uutils-mkdirp.patch
@@ -0,0 +1,14 @@
+diff --git a/lib/autoconf/programs.m4 b/lib/autoconf/programs.m4
+index 8226a7c..3b231b9 100644
+--- a/lib/autoconf/programs.m4
++++ b/lib/autoconf/programs.m4
+@@ -701,7 +701,8 @@ if test -z "$MKDIR_P"; then
+ 	   case `"$as_dir$ac_prog$ac_exec_ext" --version 2>&1` in #(
+ 	     'mkdir ('*'coreutils) '* | \
+ 	     *'BusyBox '* | \
+-	     'mkdir (fileutils) '4.1*)
++	     'mkdir (fileutils) '4.1* | \
++       'mkdir 0.0.'*)
+ 	       ac_cv_path_mkdir=$as_dir$ac_prog$ac_exec_ext
+ 	       break 3;;
+ 	   esac

From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php: replace substituteInPlace to runtime deps patch
Date: Sun, 14 Jun 2020 12:53:20 +0000
Message-ID: <90339.patch.0f4da16d7968@nixpkgs.nixlore.dev>
In-Reply-To: <90339@nixpkgs.nixlore.dev>
References: <90339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90339/commits/0f4da16d79686971f17673fc4d19d1727e993182
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 18 +++++-----
 .../php/fix-runtime-deps-php72.patch          | 35 +++++++++++++++++++
 .../php/fix-runtime-deps-php73.patch          | 35 +++++++++++++++++++
 .../php/fix-runtime-deps-php74.patch          | 35 +++++++++++++++++++
 4 files changed, 114 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/interpreters/php/fix-runtime-deps-php72.patch
 create mode 100644 pkgs/development/interpreters/php/fix-runtime-deps-php73.patch
 create mode 100644 pkgs/development/interpreters/php/fix-runtime-deps-php74.patch

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 7271235416f3..7de94df61b38 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -200,16 +200,7 @@ let
           hardeningDisable = [ "bindnow" ];
 
           preConfigure =
-          # Don't record the configure flags since this causes unnecessary
-          # runtime dependencies
           ''
-            for i in main/build-defs.h.in scripts/php-config.in; do
-              substituteInPlace $i \
-                --replace '@CONFIGURE_COMMAND@' '(omitted)' \
-                --replace '@CONFIGURE_OPTIONS@' "" \
-                --replace '@PHP_LDFLAGS@' ""
-            done
-
             export EXTENSION_DIR=$out/lib/php/extensions
 
             ./buildconf --copy --force
@@ -265,6 +256,8 @@ let
     sha256 = "0057x1s43f9jidmrl8daka6wpxclxc1b1pm5cjbz616p8nbmb9qv";
 
     extraPatches = [
+      # Don't record the configure flags since this causes unnecessary runtime dependencies
+      ./fix-runtime-deps-php72.patch
       # PKG_CONFIG need not be a relative path
       ./fix-paths-pkgconfig-php72.patch
     ]
@@ -277,6 +270,8 @@ let
     sha256 = "199l1lr7ima92icic7b1bqlb036md78m305lc3v6zd4zw8qix70d";
 
     extraPatches = [
+      # Don't record the configure flags since this causes unnecessary runtime dependencies
+      ./fix-runtime-deps-php73.patch
       # PKG_CONFIG need not be a relative path
       ./fix-paths-pkgconfig-php73.patch
     ]
@@ -287,6 +282,11 @@ let
   php74base = callPackage generic (_args // {
     version = "7.4.7";
     sha256 = "0ynq4fz54jpzh9nxvbgn3vrdad2clbac0989ai0yrj2ryc0hs3l0";
+
+    extraPatches = [
+      # Don't record the configure flags since this causes unnecessary runtime dependencies
+      ./fix-runtime-deps-php74.patch
+    ];
   });
 
   defaultPhpExtensions = { all, ... }: with all; ([
diff --git a/pkgs/development/interpreters/php/fix-runtime-deps-php72.patch b/pkgs/development/interpreters/php/fix-runtime-deps-php72.patch
new file mode 100644
index 000000000000..16ba4f6241a3
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-runtime-deps-php72.patch
@@ -0,0 +1,35 @@
+diff --git a/main/build-defs.h.in b/main/build-defs.h.in
+index 50849a11..74d6c79b 100644
+--- a/main/build-defs.h.in
++++ b/main/build-defs.h.in
+@@ -18,7 +18,7 @@
+ 
+ /* $Id$ */
+ 
+-#define CONFIGURE_COMMAND "@CONFIGURE_COMMAND@"
++#define CONFIGURE_COMMAND       ""
+ #define PHP_ADA_INCLUDE		""
+ #define PHP_ADA_LFLAGS		""
+ #define PHP_ADA_LIBS		""
+diff --git a/scripts/php-config.in b/scripts/php-config.in
+index d6c62ccf..489b4094 100644
+--- a/scripts/php-config.in
++++ b/scripts/php-config.in
+@@ -8,7 +8,7 @@ version="@PHP_VERSION@"
+ vernum="@PHP_VERSION_ID@"
+ include_dir="@includedir@/php"
+ includes="-I$include_dir -I$include_dir/main -I$include_dir/TSRM -I$include_dir/Zend -I$include_dir/ext -I$include_dir/ext/date/lib"
+-ldflags="@PHP_LDFLAGS@"
++ldflags=""
+ libs="@EXTRA_LIBS@"
+ extension_dir='@EXTENSION_DIR@'
+ man_dir=`eval echo @mandir@`
+@@ -17,7 +17,7 @@ program_suffix="@program_suffix@"
+ exe_extension="@EXEEXT@"
+ php_cli_binary=NONE
+ php_cgi_binary=NONE
+-configure_options="@CONFIGURE_OPTIONS@"
++configure_options=""
+ php_sapis="@PHP_INSTALLED_SAPIS@"
+ 
+ # Set php_cli_binary and php_cgi_binary if available
diff --git a/pkgs/development/interpreters/php/fix-runtime-deps-php73.patch b/pkgs/development/interpreters/php/fix-runtime-deps-php73.patch
new file mode 100644
index 000000000000..5f03a9b3eb05
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-runtime-deps-php73.patch
@@ -0,0 +1,35 @@
+diff --git a/main/build-defs.h.in b/main/build-defs.h.in
+index 67712b7b..5ed7d47a 100644
+--- a/main/build-defs.h.in
++++ b/main/build-defs.h.in
+@@ -16,7 +16,7 @@
+    +----------------------------------------------------------------------+
+ */
+ 
+-#define CONFIGURE_COMMAND "@CONFIGURE_COMMAND@"
++#define CONFIGURE_COMMAND       ""
+ #define PHP_ADA_INCLUDE		""
+ #define PHP_ADA_LFLAGS		""
+ #define PHP_ADA_LIBS		""
+diff --git a/scripts/php-config.in b/scripts/php-config.in
+index d6c62ccf..489b4094 100644
+--- a/scripts/php-config.in
++++ b/scripts/php-config.in
+@@ -8,7 +8,7 @@ version="@PHP_VERSION@"
+ vernum="@PHP_VERSION_ID@"
+ include_dir="@includedir@/php"
+ includes="-I$include_dir -I$include_dir/main -I$include_dir/TSRM -I$include_dir/Zend -I$include_dir/ext -I$include_dir/ext/date/lib"
+-ldflags="@PHP_LDFLAGS@"
++ldflags=""
+ libs="@EXTRA_LIBS@"
+ extension_dir='@EXTENSION_DIR@'
+ man_dir=`eval echo @mandir@`
+@@ -17,7 +17,7 @@ program_suffix="@program_suffix@"
+ exe_extension="@EXEEXT@"
+ php_cli_binary=NONE
+ php_cgi_binary=NONE
+-configure_options="@CONFIGURE_OPTIONS@"
++configure_options=""
+ php_sapis="@PHP_INSTALLED_SAPIS@"
+ 
+ # Set php_cli_binary and php_cgi_binary if available
diff --git a/pkgs/development/interpreters/php/fix-runtime-deps-php74.patch b/pkgs/development/interpreters/php/fix-runtime-deps-php74.patch
new file mode 100644
index 000000000000..e5a1e0a6de12
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-runtime-deps-php74.patch
@@ -0,0 +1,35 @@
+diff --git a/main/build-defs.h.in b/main/build-defs.h.in
+index f0075268..a41353d0 100644
+--- a/main/build-defs.h.in
++++ b/main/build-defs.h.in
+@@ -16,7 +16,7 @@
+    +----------------------------------------------------------------------+
+ */
+ 
+-#define CONFIGURE_COMMAND "@CONFIGURE_COMMAND@"
++#define CONFIGURE_COMMAND       ""
+ #define PHP_ODBC_CFLAGS	"@ODBC_CFLAGS@"
+ #define PHP_ODBC_LFLAGS		"@ODBC_LFLAGS@"
+ #define PHP_ODBC_LIBS		"@ODBC_LIBS@"
+diff --git a/scripts/php-config.in b/scripts/php-config.in
+index 9271e872..2a1052f1 100644
+--- a/scripts/php-config.in
++++ b/scripts/php-config.in
+@@ -8,7 +8,7 @@ version="@PHP_VERSION@"
+ vernum="@PHP_VERSION_ID@"
+ include_dir="@includedir@/php"
+ includes="-I$include_dir -I$include_dir/main -I$include_dir/TSRM -I$include_dir/Zend -I$include_dir/ext -I$include_dir/ext/date/lib"
+-ldflags="@PHP_LDFLAGS@"
++ldflags=""
+ libs="@EXTRA_LIBS@"
+ extension_dir='@EXTENSION_DIR@'
+ man_dir=`eval echo @mandir@`
+@@ -17,7 +17,7 @@ program_suffix="@program_suffix@"
+ exe_extension="@EXEEXT@"
+ php_cli_binary=NONE
+ php_cgi_binary=NONE
+-configure_options="@CONFIGURE_OPTIONS@"
++configure_options=""
+ php_sapis="@PHP_INSTALLED_SAPIS@"
+ ini_dir="@EXPANDED_PHP_CONFIG_FILE_SCAN_DIR@"
+ ini_path="@EXPANDED_PHP_CONFIG_FILE_PATH@"

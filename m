From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] php81Extensions.tokenizer: fix build
Date: Mon, 16 May 2022 01:59:01 +0000
Message-ID: <173220.patch.528d3bff9a2b@nixpkgs.nixlore.dev>
In-Reply-To: <173220@nixpkgs.nixlore.dev>
References: <173220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173220/commits/528d3bff9a2b0be74252be01b724617c15a5509a
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf7f4c058e822ee8eeaa2120c45f04b5b460a5db)
(cherry picked from commit 2dbf96e7cc594162706e88e01f406e27ca8ebd82)
---
 .../interpreters/php/fix-tokenizer-php81.patch       | 12 ++++++++++++
 pkgs/top-level/php-packages.nix                      |  6 +++++-
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/php/fix-tokenizer-php81.patch

diff --git a/pkgs/development/interpreters/php/fix-tokenizer-php81.patch b/pkgs/development/interpreters/php/fix-tokenizer-php81.patch
new file mode 100644
index 000000000000..b43eeefa3c28
--- /dev/null
+++ b/pkgs/development/interpreters/php/fix-tokenizer-php81.patch
@@ -0,0 +1,12 @@
+diff --git a/ext/tokenizer/Makefile.frag b/ext/tokenizer/Makefile.frag
+index 745cbfce91..07bace6022 100644
+--- a/ext/tokenizer/Makefile.frag
++++ b/ext/tokenizer/Makefile.frag
+@@ -1,5 +1,5 @@
+-$(top_srcdir)/ext/tokenizer/tokenizer_data.c: $(top_srcdir)/Zend/zend_language_parser.y
++$(top_srcdir)/tokenizer_data.c: $(top_srcdir)/../../Zend/zend_language_parser.y
+ 	@if test ! -z "$(PHP)"; then \
+ 		$(PHP) $(srcdir)/tokenizer_data_gen.php; \
+ 	fi;
+-$(builddir)/tokenizer.lo: $(top_srcdir)/Zend/zend_language_parser.c $(top_srcdir)/Zend/zend_language_scanner.c
++$(builddir)/tokenizer.lo: $(top_srcdir)/../../Zend/zend_language_parser.c $(top_srcdir)/../../Zend/zend_language_scanner.c
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0aefbeee4e0a..ea36bf278c03 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -545,7 +545,11 @@ lib.makeScope pkgs.newScope (self: with self; {
         { name = "sysvsem"; }
         { name = "sysvshm"; }
         { name = "tidy"; configureFlags = [ "--with-tidy=${html-tidy}" ]; doCheck = false; }
-        { name = "tokenizer"; }
+        {
+          name = "tokenizer";
+          patches = lib.optional (lib.versionAtLeast php.version "8.1")
+            ../development/interpreters/php/fix-tokenizer-php81.patch;
+        }
         {
           name = "wddx";
           buildInputs = [ libxml2 ];

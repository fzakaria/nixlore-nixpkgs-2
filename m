From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: fix tests for cross compile targets
Date: Sun, 30 Jul 2023 11:06:26 +0000
Message-ID: <246176.patch.71d9bb7cc68d@nixpkgs.nixlore.dev>
In-Reply-To: <246176@nixpkgs.nixlore.dev>
References: <246176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246176/commits/71d9bb7cc68d320d10b72470ff425356aa18f456
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/ccache/default.nix |  6 ++--
 .../tools/misc/ccache/fix-objdump-path.patch  | 29 +++++++++++++++++++
 .../misc/ccache/force-objdump-on-darwin.patch | 29 -------------------
 3 files changed, 33 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/tools/misc/ccache/fix-objdump-path.patch
 delete mode 100644 pkgs/development/tools/misc/ccache/force-objdump-on-darwin.patch

diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
index e40ded4042d9..443f1b2c4570 100644
--- a/pkgs/development/tools/misc/ccache/default.nix
+++ b/pkgs/development/tools/misc/ccache/default.nix
@@ -31,9 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Linux it uses objdump. We don't have dwarfdump packaged for
     # Darwin, so this patch updates the test to also use objdump on
     # Darwin.
+    # Additionally, when cross compiling, the correct target prefix
+    # needs to be set.
     (substituteAll {
-      src = ./force-objdump-on-darwin.patch;
-      objdump = "${binutils.bintools}/bin/objdump";
+      src = ./fix-objdump-path.patch;
+      objdump = "${binutils.bintools}/bin/${binutils.targetPrefix}objdump";
     })
   ];
 
diff --git a/pkgs/development/tools/misc/ccache/fix-objdump-path.patch b/pkgs/development/tools/misc/ccache/fix-objdump-path.patch
new file mode 100644
index 000000000000..04c431aafb74
--- /dev/null
+++ b/pkgs/development/tools/misc/ccache/fix-objdump-path.patch
@@ -0,0 +1,29 @@
+diff --git a/test/run b/test/run
+index 43a57312..398be8d8 100755
+--- a/test/run
++++ b/test/run
+@@ -148,21 +148,17 @@ file_size() {
+ objdump_cmd() {
+     local file="$1"
+ 
+-    if $HOST_OS_APPLE; then
+-        xcrun dwarfdump -r 0 "$file"
+-    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
++    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
+         # For some reason objdump only shows the basename of the file, so fall
+         # back to brute force and ignorance.
+         strings "$1"
+     else
+-        objdump -W "$file"
++        @objdump@ -W "$file"
+     fi
+ }
+ 
+ objdump_grep_cmd() {
+-    if $HOST_OS_APPLE; then
+-        grep -Fq "\"$1\""
+-    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
++    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
+         grep -Fq "$1"
+     else
+         grep -Fq ": $1"
diff --git a/pkgs/development/tools/misc/ccache/force-objdump-on-darwin.patch b/pkgs/development/tools/misc/ccache/force-objdump-on-darwin.patch
deleted file mode 100644
index 04c431aafb74..000000000000
--- a/pkgs/development/tools/misc/ccache/force-objdump-on-darwin.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/test/run b/test/run
-index 43a57312..398be8d8 100755
---- a/test/run
-+++ b/test/run
-@@ -148,21 +148,17 @@ file_size() {
- objdump_cmd() {
-     local file="$1"
- 
--    if $HOST_OS_APPLE; then
--        xcrun dwarfdump -r 0 "$file"
--    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-+    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-         # For some reason objdump only shows the basename of the file, so fall
-         # back to brute force and ignorance.
-         strings "$1"
-     else
--        objdump -W "$file"
-+        @objdump@ -W "$file"
-     fi
- }
- 
- objdump_grep_cmd() {
--    if $HOST_OS_APPLE; then
--        grep -Fq "\"$1\""
--    elif $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-+    if $HOST_OS_WINDOWS || $HOST_OS_CYGWIN; then
-         grep -Fq "$1"
-     else
-         grep -Fq ": $1"

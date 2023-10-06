From: "Gustavo Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtickit: refactor derivation
Date: Fri, 06 Oct 2023 23:34:29 +0000
Message-ID: <259479.patch.f2938bf6ae5a@nixpkgs.nixlore.dev>
In-Reply-To: <259479@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479/commits/f2938bf6ae5aeb27e8c9061097c66e4a8e90b39c
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Use `let in` statement instead of `rec` keyword;
2. enable parallel building;
3. rename patch file;
---
 ...01-skip-test-18term-builder-on-macos.patch | 27 +++++++++++++++++++
 .../libraries/libtickit/default.nix           | 25 ++++++++++++-----
 .../libraries/libtickit/skipTestMacOS.patch   | 27 -------------------
 3 files changed, 45 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch
 delete mode 100644 pkgs/development/libraries/libtickit/skipTestMacOS.patch

diff --git a/pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch b/pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch
new file mode 100644
index 000000000000..3ecdf75f06f8
--- /dev/null
+++ b/pkgs/development/libraries/libtickit/001-skip-test-18term-builder-on-macos.patch
@@ -0,0 +1,27 @@
+From 6179359c0b9247ae981b8b2a2897eabc921147fd Mon Sep 17 00:00:00 2001
+From: Gustavo Coutinho de Souza <dev@onemoresuza.mailer.me>
+Date: Tue, 8 Aug 2023 15:45:43 -0300
+Subject: [PATCH] test: skip test 18 if on MacOS
+
+---
+ t/18term-builder.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/t/18term-builder.c b/t/18term-builder.c
+index 8b23ab4..c1b64a2 100644
+--- a/t/18term-builder.c
++++ b/t/18term-builder.c
+@@ -21,6 +21,11 @@ static void output(TickitTerm *tt, const char *bytes, size_t len, void *user)
+ 
+ int main(int argc, char *argv[])
+ {
++
++  #if defined(__APPLE__) || defined(__MACH__)
++    skip_all("the test does not seem to work on MacOS");
++    return exit_status();
++  #endif
+   // getstr override
+   {
+     /* We need a termtype that isn't xterm, but that will actually load.
+-- 
+2.41.0
diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
index 4b5296c89566..54386e57a0ac 100644
--- a/pkgs/development/libraries/libtickit/default.nix
+++ b/pkgs/development/libraries/libtickit/default.nix
@@ -7,9 +7,12 @@
 , libtermkey
 , unibilium
 }:
-stdenv.mkDerivation rec {
-  pname = "libtickit";
+let
   version = "0.4.3";
+in
+stdenv.mkDerivation {
+  pname = "libtickit";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "leonerd";
@@ -18,25 +21,33 @@ stdenv.mkDerivation rec {
     hash = "sha256-QCrym8g5J1qwsFpU/PB8zZIWdM3YzOySknISSbQE4Sc=";
   };
 
-  makeFlags = [
-    "PREFIX=$(out)"
-    "LIBTOOL=${lib.getExe libtool}"
+  patches = [
+    # Disabled on darwin, since test assumes TERM=linux
+    ./001-skip-test-18term-builder-on-macos.patch
   ];
 
   nativeBuildInputs = [
     pkg-config
     libtool
   ];
+
   buildInputs = [
     libtermkey
     unibilium
   ];
+
   nativeCheckInputs = [ perl ];
 
-  patches = [
-    ./skipTestMacOS.patch
+  makeFlags = [
+    "LIBTOOL=${lib.getExe libtool}"
   ];
 
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  enableParallelBuilding = true;
+
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/libtickit/skipTestMacOS.patch b/pkgs/development/libraries/libtickit/skipTestMacOS.patch
deleted file mode 100644
index 3ecdf75f06f8..000000000000
--- a/pkgs/development/libraries/libtickit/skipTestMacOS.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 6179359c0b9247ae981b8b2a2897eabc921147fd Mon Sep 17 00:00:00 2001
-From: Gustavo Coutinho de Souza <dev@onemoresuza.mailer.me>
-Date: Tue, 8 Aug 2023 15:45:43 -0300
-Subject: [PATCH] test: skip test 18 if on MacOS
-
----
- t/18term-builder.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/t/18term-builder.c b/t/18term-builder.c
-index 8b23ab4..c1b64a2 100644
---- a/t/18term-builder.c
-+++ b/t/18term-builder.c
-@@ -21,6 +21,11 @@ static void output(TickitTerm *tt, const char *bytes, size_t len, void *user)
- 
- int main(int argc, char *argv[])
- {
-+
-+  #if defined(__APPLE__) || defined(__MACH__)
-+    skip_all("the test does not seem to work on MacOS");
-+    return exit_status();
-+  #endif
-   // getstr override
-   {
-     /* We need a termtype that isn't xterm, but that will actually load.
--- 
-2.41.0

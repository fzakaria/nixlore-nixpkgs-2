From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] llvm: fix building for non-stable chromium
Date: Mon, 26 Oct 2020 19:32:10 +0000
Message-ID: <101786.patch.4d969d343947@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786/commits/4d969d34394709ce26ec89f474b815341e48d443
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/11/fix-out-of-tree-build.patch       | 53 +++++++++++++++++++
 pkgs/development/compilers/llvm/11/llvm.nix   |  9 ++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/11/fix-out-of-tree-build.patch

diff --git a/pkgs/development/compilers/llvm/11/fix-out-of-tree-build.patch b/pkgs/development/compilers/llvm/11/fix-out-of-tree-build.patch
new file mode 100644
index 000000000000..f1bc3043df32
--- /dev/null
+++ b/pkgs/development/compilers/llvm/11/fix-out-of-tree-build.patch
@@ -0,0 +1,53 @@
+From 5e4409f30817798377689ef6c229f1c82815e6e8 Mon Sep 17 00:00:00 2001
+From: Dave Airlie <airlied@redhat.com>
+Date: Tue, 6 Oct 2020 18:13:44 -0400
+Subject: [PATCH] Fix out-of-tree clang build due to sysexits change
+
+The sysexists change broke clang building out of tree against llvm.
+
+https://reviews.llvm.org/D88467
+---
+ llvm/include/llvm/Config/config.h.cmake      | 3 ---
+ llvm/include/llvm/Config/llvm-config.h.cmake | 3 +++
+ llvm/include/llvm/Support/ExitCodes.h        | 2 +-
+ 3 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/llvm/include/llvm/Config/config.h.cmake b/llvm/include/llvm/Config/config.h.cmake
+index 9ad0d827dfd8..fc3f94570e98 100644
+--- a/llvm/include/llvm/Config/config.h.cmake
++++ b/llvm/include/llvm/Config/config.h.cmake
+@@ -208,9 +208,6 @@
+ /* Define to 1 if you have the <sys/types.h> header file. */
+ #cmakedefine HAVE_SYS_TYPES_H ${HAVE_SYS_TYPES_H}
+ 
+-/* Define to 1 if you have the <sysexits.h> header file. */
+-#cmakedefine HAVE_SYSEXITS_H ${HAVE_SYSEXITS_H}
+-
+ /* Define if the setupterm() function is supported this platform. */
+ #cmakedefine LLVM_ENABLE_TERMINFO ${LLVM_ENABLE_TERMINFO}
+ 
+diff --git a/llvm/include/llvm/Config/llvm-config.h.cmake b/llvm/include/llvm/Config/llvm-config.h.cmake
+index ee299876825e..452c56e408de 100644
+--- a/llvm/include/llvm/Config/llvm-config.h.cmake
++++ b/llvm/include/llvm/Config/llvm-config.h.cmake
+@@ -88,4 +88,7 @@
+ /* Define if LLVM was built with a dependency to the tensorflow compiler */
+ #cmakedefine LLVM_HAVE_TF_AOT
+ 
++/* Define to 1 if you have the <sysexits.h> header file. */
++#cmakedefine HAVE_SYSEXITS_H ${HAVE_SYSEXITS_H}
++
+ #endif
+diff --git a/llvm/include/llvm/Support/ExitCodes.h b/llvm/include/llvm/Support/ExitCodes.h
+index 2715c5ca4128..b9041f5557d5 100644
+--- a/llvm/include/llvm/Support/ExitCodes.h
++++ b/llvm/include/llvm/Support/ExitCodes.h
+@@ -16,7 +16,7 @@
+ #ifndef LLVM_SUPPORT_EXITCODES_H
+ #define LLVM_SUPPORT_EXITCODES_H
+ 
+-#include "llvm/Config/config.h"
++#include "llvm/Config/llvm-config.h"
+ 
+ #if HAVE_SYSEXITS_H
+ #include <sysexits.h>
diff --git a/pkgs/development/compilers/llvm/11/llvm.nix b/pkgs/development/compilers/llvm/11/llvm.nix
index 9fb39c38961e..1ccef8a29440 100644
--- a/pkgs/development/compilers/llvm/11/llvm.nix
+++ b/pkgs/development/compilers/llvm/11/llvm.nix
@@ -10,6 +10,8 @@
 , version
 , release_version
 , buildOverride
+, chromiumBeta
+, chromiumDev
 , zlib
 , buildPackages
 , debugVersion ? false
@@ -97,6 +99,13 @@ in stdenv.mkDerivation (rec {
     rm test/ExecutionEngine/frem.ll
   '' + ''
     patchShebangs test/BugPoint/compile-custom.ll.py
+  '' + optionalString (
+    (buildOverride == chromiumBeta.upstream-info.deps.clang) ||
+    (buildOverride == chromiumDev.upstream-info.deps.clang)
+  ) ''
+    # Apply patch needed to build llvm versions from non-stable chromium
+    # TODO Also apply this for chromium stable once it's needed
+    patch -p2 -i ${./fix-out-of-tree-build.patch}
   '';
 
   # hacky fix: created binaries need to be run before installation

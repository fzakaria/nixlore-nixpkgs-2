From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/54] Libc: Merge TARGET_OS_EMBEDDED patches
Date: Wed, 09 Jun 2021 22:28:24 +0000
Message-ID: <126411.patch.b1122c283de0@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/b1122c283de06bdd918828884fb6414cab8d7abe
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both patches implement the same fix so they'll probably have to be
removed at the same time. This avoids one of them being left behind.
---
 ..._EMBEDDED-in-std-lib-io-if-not-defin.patch | 47 +++++++++++++++++++
 ...OS_EMBEDDED-in-stdlib-if-not-defined.patch | 32 -------------
 ..._OS_EMBEDDED-in-stdio-if-not-defined.patch | 26 ----------
 .../apple-source-releases/Libc/default.nix    |  3 +-
 4 files changed, 48 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/Libc/0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch b/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
new file mode 100644
index 000000000000..2ba67734c544
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
@@ -0,0 +1,47 @@
+From 187d0e8847d080790b22724352e51de50d214dd8 Mon Sep 17 00:00:00 2001
+From: toonn <toonn@toonn.io>
+Date: Tue, 27 Jul 2021 15:12:14 +0200
+Subject: [PATCH] Define TARGET_OS_EMBEDDED in std{lib,io} if not defined
+
+Originally attempted including `TargetConditionals.h` but this had
+knock-on effects, for example, breaking the zlib build because of
+`TARGET_OS_MAC` getting defined.
+
+This should be the lowest impact solution and corresponds to the default
+behavior IIUC.
+---
+ include/stdio.h  | 3 +++
+ include/stdlib.h | 3 +++
+ 2 files changed, 6 insertions(+)
+
+diff --git a/include/stdio.h b/include/stdio.h
+index d0cf7a5..487496e 100644
+--- a/include/stdio.h
++++ b/include/stdio.h
+@@ -351,6 +351,9 @@ __END_DECLS
+ /* Additional functionality provided by:
+  * POSIX.2-1992 C Language Binding Option
+  */
++#ifndef TARGET_OS_EMBEDDED
++#  define TARGET_OS_EMBEDDED 0
++#endif
+ #if TARGET_OS_EMBEDDED
+ #define __swift_unavailable_on(osx_msg, ios_msg) __swift_unavailable(ios_msg)
+ #else
+diff --git a/include/stdlib.h b/include/stdlib.h
+index c04d3a7..0b454ba 100644
+--- a/include/stdlib.h
++++ b/include/stdlib.h
+@@ -183,6 +183,9 @@ unsigned long long
+ #ifndef LIBC_ALIAS_SYSTEM
+ //End-Libc
+ 
++#ifndef TARGET_OS_EMBEDDED
++#  define TARGET_OS_EMBEDDED 0
++#endif
+ #if TARGET_OS_EMBEDDED
+ #define __swift_unavailable_on(osx_msg, ios_msg) __swift_unavailable(ios_msg)
+ #else
+-- 
+2.17.2 (Apple Git-113)
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch b/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch
deleted file mode 100644
index 0464e15c3624..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/Libc/0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From c0ab867bb7888401957539b0348902028a2be6e0 Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Tue, 27 Jul 2021 15:12:14 +0200
-Subject: [PATCH] Define TARGET_OS_EMBEDDED in stdlib if not defined
-
-Originally attempted including `TargetConditionals.h` but this had
-knock-on effects, for example, breaking the zlib build because of
-`TARGET_OS_MAC` getting defined.
-
-This should be the lowest impact solution and corresponds to the default
-behavior IIUC.
----
- include/stdlib.h | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/include/stdlib.h b/include/stdlib.h
-index c04d3a7..0b454ba 100644
---- a/include/stdlib.h
-+++ b/include/stdlib.h
-@@ -183,6 +183,9 @@ unsigned long long
- #ifndef LIBC_ALIAS_SYSTEM
- //End-Libc
- 
-+#ifndef TARGET_OS_EMBEDDED
-+#  define TARGET_OS_EMBEDDED 0
-+#endif
- #if TARGET_OS_EMBEDDED
- #define __swift_unavailable_on(osx_msg, ios_msg) __swift_unavailable(ios_msg)
- #else
--- 
-2.17.2 (Apple Git-113)
-
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch b/pkgs/os-specific/darwin/apple-source-releases/Libc/0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch
deleted file mode 100644
index 880c80883bf4..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/Libc/0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 26a721ca68bb06cb815c49f4ac28bb9de8bb2cba Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Tue, 27 Jul 2021 20:03:40 +0200
-Subject: [PATCH 2/2] Define TARGET_OS_EMBEDDED in stdio if not defined
-
----
- include/stdio.h | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/include/stdio.h b/include/stdio.h
-index d0cf7a5..487496e 100644
---- a/include/stdio.h
-+++ b/include/stdio.h
-@@ -351,6 +351,9 @@ __END_DECLS
- /* Additional functionality provided by:
-  * POSIX.2-1992 C Language Binding Option
-  */
-+#ifndef TARGET_OS_EMBEDDED
-+#  define TARGET_OS_EMBEDDED 0
-+#endif
- #if TARGET_OS_EMBEDDED
- #define __swift_unavailable_on(osx_msg, ios_msg) __swift_unavailable(ios_msg)
- #else
--- 
-2.17.2 (Apple Git-113)
-
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
index 5a8498a137d6..915d3a61f816 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
@@ -4,8 +4,7 @@ appleDerivation' stdenvNoCC {
   nativeBuildInputs = [ ed unifdef ];
 
   patches = [
-    ./0001-Define-TARGET_OS_EMBEDDED-in-stdlib-if-not-defined.patch
-    ./0002-Define-TARGET_OS_EMBEDDED-in-stdio-if-not-defined.patch
+    ./0001-Define-TARGET_OS_EMBEDDED-in-std-lib-io-if-not-defin.patch
   ];
 
   # TODO: asl.h actually comes from syslog project now

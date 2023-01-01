From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: fix #195090
Date: Sun, 01 Jan 2023 22:37:24 +0000
Message-ID: <208676.patch.2d713823a77e@nixpkgs.nixlore.dev>
In-Reply-To: <208676@nixpkgs.nixlore.dev>
References: <208676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208676/commits/2d713823a77e84c0a8d783c9e63a6cc219f564ec
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch message is in that file; also submitted upstream but that will
probably take a while, so this is a stopgap until then.
---
 ...log-level-for-Expiring-subscriptions.patch | 29 +++++++++++++++++++
 pkgs/misc/cups/0001-TargetConditionals.patch  | 29 -------------------
 pkgs/misc/cups/default.nix                    |  4 +++
 3 files changed, 33 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/misc/cups/0001-Increase-log-level-for-Expiring-subscriptions.patch
 delete mode 100644 pkgs/misc/cups/0001-TargetConditionals.patch

diff --git a/pkgs/misc/cups/0001-Increase-log-level-for-Expiring-subscriptions.patch b/pkgs/misc/cups/0001-Increase-log-level-for-Expiring-subscriptions.patch
new file mode 100644
index 000000000000..d686b24af601
--- /dev/null
+++ b/pkgs/misc/cups/0001-Increase-log-level-for-Expiring-subscriptions.patch
@@ -0,0 +1,29 @@
+From 7225df2a2a52309dcb11922d718f79329cbdaefb Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Mon, 2 Jan 2023 00:20:51 +0200
+Subject: [PATCH] Increase log level for "Expiring subscriptions..."
+
+Fixes https://github.com/NixOS/nixpkgs/issues/195090.
+
+NixOS systems with Avahi enabled would previously spam the journal with
+this log message once a second: this hides that spam behind the log level.
+---
+ scheduler/subscriptions.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/scheduler/subscriptions.c b/scheduler/subscriptions.c
+index 2dbb28f85..9b31ec250 100644
+--- a/scheduler/subscriptions.c
++++ b/scheduler/subscriptions.c
+@@ -621,7 +621,7 @@ cupsdExpireSubscriptions(
+   curtime = time(NULL);
+   update  = 0;
+ 
+-  cupsdLogMessage(CUPSD_LOG_INFO, "Expiring subscriptions...");
++  cupsdLogMessage(CUPSD_LOG_DEBUG, "Expiring subscriptions...");
+ 
+   for (sub = (cupsd_subscription_t *)cupsArrayFirst(Subscriptions);
+        sub;
+-- 
+2.38.1
+
diff --git a/pkgs/misc/cups/0001-TargetConditionals.patch b/pkgs/misc/cups/0001-TargetConditionals.patch
deleted file mode 100644
index 42cd4c051d4b..000000000000
--- a/pkgs/misc/cups/0001-TargetConditionals.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 1204c841999808ba27267a0039777dcbccdcd6e3 Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Sun, 27 Jun 2021 12:30:08 +0200
-Subject: [PATCH] TargetConditionals
-
----
- test/ippserver.c | 6 +++++-
- 1 file changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/test/ippserver.c b/test/ippserver.c
-index 38b304f..68ccab1 100644
---- a/test/ippserver.c
-+++ b/test/ippserver.c
-@@ -25,7 +25,11 @@
-  * Include necessary headers...
-  */
- 
--#include <config.h>			/* CUPS configuration header */
-+#ifdef __APPLE__
-+#  include <xcode/config.h>		/* CUPS configuration header macOS */
-+#else
-+#  include <config.h>			/* CUPS configuration header */
-+#endif /* __APPLE__ */
- #include <cups/cups.h>			/* Public API */
- #include <cups/string-private.h>	/* CUPS string functions */
- #include <cups/thread-private.h>	/* For multithreading functions */
--- 
-2.17.2 (Apple Git-113)
-
diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
index b707647377ca..72fee09dc4e8 100644
--- a/pkgs/misc/cups/default.nix
+++ b/pkgs/misc/cups/default.nix
@@ -35,6 +35,10 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "lib" "dev" "man" ];
 
+  patches = [
+    ./0001-Increase-log-level-for-Expiring-subscriptions.patch
+  ];
+
   postPatch = ''
     substituteInPlace cups/testfile.c \
       --replace 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'

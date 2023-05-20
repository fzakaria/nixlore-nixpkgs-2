From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocf-resource-agents: Fix build on i686
Date: Sat, 20 May 2023 12:07:41 +0000
Message-ID: <233009.patch.1fc104635377@nixpkgs.nixlore.dev>
In-Reply-To: <233009@nixpkgs.nixlore.dev>
References: <233009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233009/commits/1fc104635377e11bcf117fae849cbe2f2aa283aa
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...mon-Fix-printf-format-string-on-i686.patch | 34 +++++++++++++++++++
 .../linux/ocf-resource-agents/default.nix     |  5 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ocf-resource-agents/0001-storage_mon-Fix-printf-format-string-on-i686.patch

diff --git a/pkgs/os-specific/linux/ocf-resource-agents/0001-storage_mon-Fix-printf-format-string-on-i686.patch b/pkgs/os-specific/linux/ocf-resource-agents/0001-storage_mon-Fix-printf-format-string-on-i686.patch
new file mode 100644
index 000000000000..dba99c9776d0
--- /dev/null
+++ b/pkgs/os-specific/linux/ocf-resource-agents/0001-storage_mon-Fix-printf-format-string-on-i686.patch
@@ -0,0 +1,34 @@
+From 5ff43935d87b727fdd2a26781f22d6519bfe0fc2 Mon Sep 17 00:00:00 2001
+From: Tobias Markus <tobias@miglix.eu>
+Date: Sat, 20 May 2023 13:53:03 +0200
+Subject: [PATCH] storage_mon: Fix printf format string on i686
+
+---
+ tools/storage_mon.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/tools/storage_mon.c b/tools/storage_mon.c
+index f829c508..8af28beb 100644
+--- a/tools/storage_mon.c
++++ b/tools/storage_mon.c
+@@ -67,7 +67,7 @@ static void *test_device(const char *device, int verbose, int inject_error_perce
+ 		goto error;
+ 	}
+ 	if (verbose) {
+-		printf("%s: opened %s O_DIRECT, size=%zu\n", device, (flags & O_DIRECT)?"with":"without", devsize);
++		printf("%s: opened %s O_DIRECT, size=%llu\n", device, (flags & O_DIRECT)?"with":"without", devsize);
+ 	}
+ 
+ 	/* Don't fret about real randomness */
+@@ -120,7 +120,7 @@ static void *test_device(const char *device, int verbose, int inject_error_perce
+ 			goto error;
+ 		}
+ 		if (res < (int)sizeof(buffer)) {
+-			fprintf(stderr, "Failed to read %ld bytes from %s, got %d\n", sizeof(buffer), device, res);
++			fprintf(stderr, "Failed to read %zd bytes from %s, got %d\n", sizeof(buffer), device, res);
+ 			goto error;
+ 		}
+ 	}
+-- 
+2.40.1
+
diff --git a/pkgs/os-specific/linux/ocf-resource-agents/default.nix b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
index 8f99d006b8bb..e0a5301ff35e 100644
--- a/pkgs/os-specific/linux/ocf-resource-agents/default.nix
+++ b/pkgs/os-specific/linux/ocf-resource-agents/default.nix
@@ -42,6 +42,11 @@ let
       python3
     ];
 
+    patches = [
+      # See https://github.com/ClusterLabs/resource-agents/pull/1870
+      ./0001-storage_mon-Fix-printf-format-string-on-i686.patch
+    ];
+
     env.NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
       # Needed with GCC 12 but breaks on darwin (with clang) or older gcc
       "-Wno-error=maybe-uninitialized"

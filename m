From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libblockdev: Fix build with glib 2.69
Date: Wed, 14 Jul 2021 20:17:02 +0000
Message-ID: <130222.patch.1973e425e1fe@nixpkgs.nixlore.dev>
In-Reply-To: <130222@nixpkgs.nixlore.dev>
References: <130222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130222/commits/1973e425e1fe24b379282329904e906f7c4ed977
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is one more reason why you shouldn't use -Werror in
release. It provides no benefit (you could have done this
in CI only), and only annoys maintainers.
---
 .../libraries/libblockdev/default.nix            |  5 +++++
 .../exec-Fix-deprecated-glib-function-call.patch | 16 ++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/libblockdev/exec-Fix-deprecated-glib-function-call.patch

diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
index 9b1654420e74..84bafba4ebf1 100644
--- a/pkgs/development/libraries/libblockdev/default.nix
+++ b/pkgs/development/libraries/libblockdev/default.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/storaged-project/libblockdev/commit/5528baef6ccc835a06c45f9db34a2c9c3f2dd940.patch";
       sha256 = "jxq4BLeyTMeNvBvY8k8QXIvYSJ2Gah0J75pq6FpG7PM=";
     })
+
+    # fix build with glib 2.69 (g_spawn_check_exit_status -> g_spawn_check_wait_status)
+    # https://github.com/storaged-project/libblockdev/pull/641
+    # Modified to apply on 2.25
+    ./exec-Fix-deprecated-glib-function-call.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/libraries/libblockdev/exec-Fix-deprecated-glib-function-call.patch b/pkgs/development/libraries/libblockdev/exec-Fix-deprecated-glib-function-call.patch
new file mode 100644
index 000000000000..f4695af6d616
--- /dev/null
+++ b/pkgs/development/libraries/libblockdev/exec-Fix-deprecated-glib-function-call.patch
@@ -0,0 +1,16 @@
+--- a/src/utils/exec.c
++++ b/src/utils/exec.c
+@@ -229,7 +229,12 @@ gboolean bd_utils_exec_and_report_status_error (const gchar **argv, const BDExtr
+     /* g_spawn_sync set the status in the same way waitpid() does, we need
+        to get the process exit code manually (this is similar to calling
+        WEXITSTATUS but also sets the error for terminated processes */
+-    if (!g_spawn_check_exit_status (exit_status, error)) {
++
++    #if !GLIB_CHECK_VERSION(2, 69, 0)
++    #define g_spawn_check_wait_status(x,y) (g_spawn_check_exit_status (x,y))
++    #endif
++
++    if (!g_spawn_check_wait_status (exit_status, error)) {
+         if (g_error_matches (*error, G_SPAWN_ERROR, G_SPAWN_ERROR_FAILED)) {
+             /* process was terminated abnormally (e.g. using a signal) */
+             g_free (stdout_data);

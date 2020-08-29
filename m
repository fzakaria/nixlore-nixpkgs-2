From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: add patch to allow 0555 permissions
Date: Sat, 29 Aug 2020 18:20:37 +0000
Message-ID: <96626.patch.b52dd51cfe52@nixpkgs.nixlore.dev>
In-Reply-To: <96626@nixpkgs.nixlore.dev>
References: <96626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96626/commits/b52dd51cfe52650ca74224b2b344d980dd9d3318
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 .../linux/audit/allowed-permissions.patch     | 35 ++++++++++++++++
 pkgs/os-specific/linux/audit/default.nix      | 42 ++++++++++++-------
 2 files changed, 61 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/os-specific/linux/audit/allowed-permissions.patch

diff --git a/pkgs/os-specific/linux/audit/allowed-permissions.patch b/pkgs/os-specific/linux/audit/allowed-permissions.patch
new file mode 100644
index 000000000000..0c2d58f945dc
--- /dev/null
+++ b/pkgs/os-specific/linux/audit/allowed-permissions.patch
@@ -0,0 +1,35 @@
+diff --git a/src/auditd-config.c b/src/auditd-config.c
+index 309063b..ac87857 100644
+--- a/src/auditd-config.c
++++ b/src/auditd-config.c
+@@ -771,8 +771,12 @@ static int dispatch_parser(struct nv_pair *nv, int line,
+ 	if ((buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
+ 			   (S_IRWXU|S_IRGRP|S_IXGRP) && 
+ 	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
+-			   (S_IRWXU|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH)) {
+-		audit_msg(LOG_ERR, "%s permissions should be 0750 or 0755",
++			   (S_IRWXU|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH) &&
++	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
++			   (S_IRUSR|S_IXUSR|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH) &&
++	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
++			   (S_IRUSR|S_IXUSR|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH)) {
++		audit_msg(LOG_ERR, "%s permissions should be 0750, 0755, 0555 or 0550",
+ 				nv->value);
+ 		return 1;
+ 	}
+@@ -1051,9 +1055,13 @@ static int check_exe_name(const char *val, int line)
+ 	if ((buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
+ 			   (S_IRWXU|S_IRGRP|S_IXGRP) &&
+ 	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
+-			   (S_IRWXU|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH)) {
++			   (S_IRWXU|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH) &&
++	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
++			   (S_IRUSR|S_IXUSR|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH) &&
++	    (buf.st_mode & (S_IRWXU|S_IRWXG|S_IRWXO)) !=
++			   (S_IRUSR|S_IXUSR|S_IRGRP|S_IXGRP|S_IROTH|S_IXOTH)) {
+ 		audit_msg(LOG_ERR,
+-			"%s permissions should be 0750 or 0755 - line %d",
++			"%s permissions should be 0750, 0755, 0555 or 0550 - line %d",
+ 			val, line);
+ 		return -1;
+ 	}
\ No newline at end of file
diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
index f77d71c823b8..e19f34254db5 100644
--- a/pkgs/os-specific/linux/audit/default.nix
+++ b/pkgs/os-specific/linux/audit/default.nix
@@ -1,8 +1,14 @@
-{
-  stdenv, buildPackages, fetchurl, fetchpatch,
-  runCommand,
-  autoconf, automake, libtool,
-  enablePython ? false, python ? null,
+{ stdenv
+, buildPackages
+, fetchurl
+, fetchpatch
+, runCommand
+, autoconf
+, automake
+, libtool
+, enablePython ? false
+, python ? null
+,
 }:
 
 assert enablePython -> python != null;
@@ -33,25 +39,29 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  # TODO: Remove the musl patches when
-  #         https://github.com/linux-audit/audit-userspace/pull/25
-  #       is available with the next release.
-  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
+  patches = [
+    # This patch allows us to use binary/directory permissions 0555 or 0550,
+    # which are the default ones for the nix store.
+    ./allowed-permissions.patch
+  ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [
+    # TODO: Remove the musl patches when
+    #         https://github.com/linux-audit/audit-userspace/pull/25
+    #       is available with the next release.
     (
       let patch = fetchpatch {
-            url = "https://github.com/linux-audit/audit-userspace/commit/d579a08bb1cde71f939c13ac6b2261052ae9f77e.patch";
-            name = "Add-substitue-functions-for-strndupa-rawmemchr.patch";
-            sha256 = "015bvzflg1s1k5viap30nznlpjj44a66khyc8yq0waa68qwvdlsd";
-          };
+        url = "https://github.com/linux-audit/audit-userspace/commit/d579a08bb1cde71f939c13ac6b2261052ae9f77e.patch";
+        name = "Add-substitue-functions-for-strndupa-rawmemchr.patch";
+        sha256 = "015bvzflg1s1k5viap30nznlpjj44a66khyc8yq0waa68qwvdlsd";
+      };
       in
-        runCommand "Add-substitue-functions-for-strndupa-rawmemchr.patch-fix-copyright-merge-conflict" {} ''
+      runCommand "Add-substitue-functions-for-strndupa-rawmemchr.patch-fix-copyright-merge-conflict" { } ''
           cp ${patch} $out
           substituteInPlace $out --replace \
               '-* Copyright (c) 2007-09,2011-16,2018 Red Hat Inc., Durham, North Carolina.' \
               '-* Copyright (c) 2007-09,2011-16 Red Hat Inc., Durham, North Carolina.'
         ''
-    )
-  ];
+      )
+    ];
 
   prePatch = ''
     sed -i 's,#include <sys/poll.h>,#include <poll.h>\n#include <limits.h>,' audisp/audispd.c

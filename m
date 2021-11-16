From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] openssh: Fix CVE-2021-41617
Date: Tue, 16 Nov 2021 15:55:50 +0000
Message-ID: <146260.patch.5b0c0168e998@nixpkgs.nixlore.dev>
In-Reply-To: <146260@nixpkgs.nixlore.dev>
References: <146260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146260/commits/5b0c0168e998fd13e9b19dee7f78ff9a2874e123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/openssh/CVE-2021-41617-1.patch | 30 +++++++++++++++++++
 .../networking/openssh/CVE-2021-41617-2.patch | 21 +++++++++++++
 pkgs/tools/networking/openssh/default.nix     |  6 +++-
 3 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/networking/openssh/CVE-2021-41617-1.patch
 create mode 100644 pkgs/tools/networking/openssh/CVE-2021-41617-2.patch

diff --git a/pkgs/tools/networking/openssh/CVE-2021-41617-1.patch b/pkgs/tools/networking/openssh/CVE-2021-41617-1.patch
new file mode 100644
index 000000000000..5774e07b7627
--- /dev/null
+++ b/pkgs/tools/networking/openssh/CVE-2021-41617-1.patch
@@ -0,0 +1,30 @@
+From f3cbe43e28fe71427d41cfe3a17125b972710455 Mon Sep 17 00:00:00 2001
+From: "djm@openbsd.org" <djm@openbsd.org>
+Date: Sun, 26 Sep 2021 14:01:03 +0000
+Subject: [PATCH] upstream: need initgroups() before setresgid(); reported by
+ anton@,
+
+ok deraadt@
+
+OpenBSD-Commit-ID: 6aa003ee658b316960d94078f2a16edbc25087ce
+---
+ misc.c | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/misc.c b/misc.c
+index b8d1040d1e..d94438da65 100644
+--- a/misc.c
++++ b/misc.c
+@@ -2695,6 +2695,12 @@ subprocess(const char *tag, const char *command,
+ 		}
+ 		closefrom(STDERR_FILENO + 1);
+ 
++		if (geteuid() == 0 &&
++		    initgroups(pw->pw_name, pw->pw_gid) == -1) {
++			error("%s: initgroups(%s, %u): %s", tag,
++			    pw->pw_name, (u_int)pw->pw_gid, strerror(errno));
++			_exit(1);
++		}
+ 		if (setresgid(pw->pw_gid, pw->pw_gid, pw->pw_gid) == -1) {
+ 			error("%s: setresgid %u: %s", tag, (u_int)pw->pw_gid,
+ 			    strerror(errno));
diff --git a/pkgs/tools/networking/openssh/CVE-2021-41617-2.patch b/pkgs/tools/networking/openssh/CVE-2021-41617-2.patch
new file mode 100644
index 000000000000..8a3ef8ea9849
--- /dev/null
+++ b/pkgs/tools/networking/openssh/CVE-2021-41617-2.patch
@@ -0,0 +1,21 @@
+From bf944e3794eff5413f2df1ef37cddf96918c6bde Mon Sep 17 00:00:00 2001
+From: Damien Miller <djm@mindrot.org>
+Date: Mon, 27 Sep 2021 00:03:19 +1000
+Subject: [PATCH] initgroups needs grp.h
+
+---
+ misc.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/misc.c b/misc.c
+index d94438da65..0134d69492 100644
+--- a/misc.c
++++ b/misc.c
+@@ -56,6 +56,7 @@
+ #ifdef HAVE_PATHS_H
+ # include <paths.h>
+ #include <pwd.h>
++#include <grp.h>
+ #endif
+ #ifdef SSH_TUN_OPENBSD
+ #include <net/if.h>
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 4cc943fc75f5..9cfe278a97cf 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -12,7 +12,11 @@ in {
       sha256 = "1bnpivgk98h2f9afpp88jv6g9ps83vnpxd031n2jqxi12vdf9rn3";
     };
 
-    extraPatches = [ ./ssh-keysign-8.5.patch ];
+    extraPatches = [
+      ./ssh-keysign-8.5.patch
+      ./CVE-2021-41617-1.patch
+      ./CVE-2021-41617-2.patch
+    ];
   };
 
   openssh_hpn = common rec {

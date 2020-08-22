From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: fixup musl compilation
Date: Sat, 22 Aug 2020 17:45:11 +0000
Message-ID: <96022.patch.3a1b51695c3a@nixpkgs.nixlore.dev>
In-Reply-To: <96022@nixpkgs.nixlore.dev>
References: <96022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96022/commits/3a1b51695c3aa039a544ecd8ace17e076219043e
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/util-linux/default.nix |  2 ++
 pkgs/os-specific/linux/util-linux/musl.patch  | 33 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/os-specific/linux/util-linux/musl.patch

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index fafa8fe6e836..029cb8815735 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./rtcwake-search-PATH-for-shutdown.patch
+  ] ++ lib.optional stdenv.hostPlatform.isMusl [
+    ./musl.patch
   ];
 
   outputs = [ "bin" "dev" "out" "man" ];
diff --git a/pkgs/os-specific/linux/util-linux/musl.patch b/pkgs/os-specific/linux/util-linux/musl.patch
new file mode 100644
index 000000000000..e8a07d09ad37
--- /dev/null
+++ b/pkgs/os-specific/linux/util-linux/musl.patch
@@ -0,0 +1,33 @@
+Fixup musl compilation
+
+In file included from misc-utils/kill.c:57:
+./include/pidfd-utils.h: In function 'pidfd_open':
+./include/pidfd-utils.h:20:17: error: 'SYS_pidfd_open' undeclared (first use in this function); did you mean 'pidfd_open'?
+   20 |  return syscall(SYS_pidfd_open, pid, flags);
+      |                 ^~~~~~~~~~~~~~
+      |                 pidfd_open
+./include/pidfd-utils.h:20:17: note: each undeclared identifier is reported only once for each function it appears in
+./include/pidfd-utils.h:21:1: warning: control reaches end of non-void function [-Wreturn-type]
+   21 | }
+      | ^
+
+diff -ur util-linux-2.35.2.orig/include/pidfd-utils.h util-linux-2.35.2/include/pidfd-utils.h
+--- util-linux-2.35.2.orig/include/pidfd-utils.h	2020-05-20 05:27:43.451013558 -0700
++++ util-linux-2.35.2/include/pidfd-utils.h	2020-07-18 19:28:01.513860196 -0700
+@@ -3,6 +3,7 @@
+ 
+ #if defined(__linux__)
+ # include <sys/syscall.h>
++# include <asm-generic/unistd.h>
+ # if defined(SYS_pidfd_send_signal)
+ #  include <sys/types.h>
+ 
+@@ -17,7 +18,7 @@
+ #  ifndef HAVE_PIDFD_SEND_SIGNAL
+ static inline int pidfd_open(pid_t pid, unsigned int flags)
+ {
+-	return syscall(SYS_pidfd_open, pid, flags);
++	return syscall(__NR_pidfd_open, pid, flags);
+ }
+ #  endif
+ 

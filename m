From: "Erik Jensen" <erikjensen@rkjnsn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix building of libbluray with java support
Date: Mon, 18 Jul 2022 22:20:49 +0000
Message-ID: <182021.patch.bf5a153a6bc9@nixpkgs.nixlore.dev>
In-Reply-To: <182021@nixpkgs.nixlore.dev>
References: <182021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182021/commits/bf5a153a6bc9f77b3a8c418de343da5c01a65564
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libbluray/BDJ-JARFILE-path.patch          | 32 ++++++++---------
 ...after-Oracle-Java-CPU-for-April-2022.patch | 34 +++++++++++++++++++
 .../libraries/libbluray/default.nix           |  2 +-
 3 files changed, 50 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/development/libraries/libbluray/Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch

diff --git a/pkgs/development/libraries/libbluray/BDJ-JARFILE-path.patch b/pkgs/development/libraries/libbluray/BDJ-JARFILE-path.patch
index 8d9c5d0fbba7..b0019519afd7 100644
--- a/pkgs/development/libraries/libbluray/BDJ-JARFILE-path.patch
+++ b/pkgs/development/libraries/libbluray/BDJ-JARFILE-path.patch
@@ -1,11 +1,10 @@
-diff --git a/configure.ac b/configure.ac
-index 5fd3c8de..7ae343e0 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -228,6 +228,10 @@ if test "x$use_bdjava_jar" = "xyes" && test "x$HAVE_ANT" = "xno"; then
-     AC_MSG_ERROR([BD-J requires ANT, but ant was not found. Please install it.])
- fi
- 
+diff -ur a/configure.ac b/configure.ac
+--- a/configure.ac	2022-03-03 09:05:27.000000000 -0800
++++ b/configure.ac	2022-06-04 00:35:32.154279066 -0700
+@@ -279,6 +279,10 @@
+     AS_IF([test "x$with_java12" = "xyes" -a "$BDJ_TYPE" != "j2me"], [java_code_version=1.7])
+ ])
+
 +if test "x$use_bdjava_jar" = "xyes"; then
 +  CPPFLAGS="${CPPFLAGS} -DJARDIR='\"\$(datadir)/java\"'"
 +fi
@@ -13,15 +12,14 @@ index 5fd3c8de..7ae343e0 100644
  AC_DEFINE_UNQUOTED([JAVA_ARCH], ["$java_arch"], ["Defines the architecture of the java vm."])
  AC_DEFINE_UNQUOTED([JDK_HOME], ["$JDK_HOME"], [""])
  AM_CONDITIONAL([USING_BDJAVA_BUILD_JAR], [ test $use_bdjava_jar = "yes" ])
-diff --git a/src/libbluray/bdj/bdj.c b/src/libbluray/bdj/bdj.c
-index 511ad533..e273b9e0 100644
---- a/src/libbluray/bdj/bdj.c
-+++ b/src/libbluray/bdj/bdj.c
-@@ -478,6 +478,7 @@ static const char *_find_libbluray_jar(BDJ_STORAGE *storage)
-     // pre-defined search paths for libbluray.jar
-     static const char * const jar_paths[] = {
- #ifndef _WIN32
+diff -ur a/src/libbluray/bdj/bdj.c b/src/libbluray/bdj/bdj.c
+--- a/src/libbluray/bdj/bdj.c	2022-03-03 09:05:27.000000000 -0800
++++ b/src/libbluray/bdj/bdj.c	2022-06-04 00:39:33.259603941 -0700
+@@ -533,6 +533,7 @@
+ #  ifdef __FreeBSD__
+         "/usr/local/share/java/" BDJ_JARFILE,
+ #  else
 +        JARDIR "/" BDJ_JARFILE,
          "/usr/share/java/" BDJ_JARFILE,
          "/usr/share/libbluray/lib/" BDJ_JARFILE,
- #endif
+ #  endif
diff --git a/pkgs/development/libraries/libbluray/Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch b/pkgs/development/libraries/libbluray/Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch
new file mode 100644
index 000000000000..41f858cb396d
--- /dev/null
+++ b/pkgs/development/libraries/libbluray/Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch
@@ -0,0 +1,34 @@
+From 8f26777b1ce124ff761f80ef52d6be10bcea323e Mon Sep 17 00:00:00 2001
+From: Fridrich Strba <fstrba@suse.com>
+Date: Mon, 25 Apr 2022 14:28:58 +0300
+Subject: [PATCH] Fix build failure after Oracle Java CPU for April 2022
+
+---
+ src/libbluray/bdj/java/java/io/BDFileSystem.java | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/src/libbluray/bdj/java/java/io/BDFileSystem.java b/src/libbluray/bdj/java/java/io/BDFileSystem.java
+index 03add5d1..fabe57bc 100644
+--- a/src/libbluray/bdj/java/java/io/BDFileSystem.java
++++ b/src/libbluray/bdj/java/java/io/BDFileSystem.java
+@@ -227,6 +227,17 @@ public abstract class BDFileSystem extends FileSystem {
+         return fs.isAbsolute(f);
+     }
+ 
++    public boolean isInvalid(File f) {
++        try {
++            Method m = fs.getClass().getDeclaredMethod("isInvalid", new Class[] { File.class });
++            Object[] args = new Object[] {(Object)f};
++            Boolean result = (Boolean)m.invoke(fs, args);
++            return result.booleanValue();
++        } finally {
++            return false;
++        }
++    }
++
+     public String resolve(File f) {
+         if (!booted)
+             return fs.resolve(f);
+-- 
+GitLab
+
diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
index 8d8e64502d42..103c7fafe898 100644
--- a/pkgs/development/libraries/libbluray/default.nix
+++ b/pkgs/development/libraries/libbluray/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wksPQcW3N7u2XFRP5jSVY3p3HBClGd/IAudp8RK0O3U=";
   };
 
-  patches = optional withJava ./BDJ-JARFILE-path.patch;
+  patches = optionals withJava [ ./BDJ-JARFILE-path.patch ./Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch ];
 
   nativeBuildInputs = [ pkg-config autoreconfHook ]
                       ++ optionals withJava [ ant ]

From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mongodb: backport openssl fix to 4.4
Date: Sun, 08 May 2022 01:12:03 +0000
Message-ID: <172009.patch.b2a54e1d52f1@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009/commits/b2a54e1d52f1d290cce4edd247e48df56ffb7a95
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mongodb/fix-gcc-Wno-exceptions-4.4.patch  | 27 +++++++++++++++++++
 pkgs/servers/nosql/mongodb/v4_4.nix           |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/servers/nosql/mongodb/fix-gcc-Wno-exceptions-4.4.patch

diff --git a/pkgs/servers/nosql/mongodb/fix-gcc-Wno-exceptions-4.4.patch b/pkgs/servers/nosql/mongodb/fix-gcc-Wno-exceptions-4.4.patch
new file mode 100644
index 000000000000..b91d625720ce
--- /dev/null
+++ b/pkgs/servers/nosql/mongodb/fix-gcc-Wno-exceptions-4.4.patch
@@ -0,0 +1,27 @@
+From e78b2bf6eaa0c43bd76dbb841add167b443d2bb0 Mon Sep 17 00:00:00 2001
+From: Mark Benvenuto <mark.benvenuto@mongodb.com>
+Date: Mon, 21 Jun 2021 11:36:56 -0400
+Subject: [PATCH] SERVER-57688 Fix debug gcc 11 and clang 12 builds on Fedora
+ 34
+
+---
+ SConstruct                              | 4 ----
+ src/mongo/db/query/plan_summary_stats.h | 4 +++-
+ src/mongo/util/shim_boost_assert.cpp    | 1 +
+ 3 files changed, 4 insertions(+), 5 deletions(-)
+
+diff --git a/SConstruct b/SConstruct
+index 25fd4a248d0c..23cff6f9da53 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -3108,10 +3108,6 @@ def doConfigure(myenv):
+         # harmful to capture unused variables we are suppressing for now with a plan to fix later.
+         AddToCCFLAGSIfSupported(myenv, "-Wno-unused-lambda-capture")
+ 
+-        # This warning was added in clang-5 and incorrectly flags our implementation of
+-        # exceptionToStatus(). See https://bugs.llvm.org/show_bug.cgi?id=34804
+-        AddToCCFLAGSIfSupported(myenv, "-Wno-exceptions")
+-
+         # Enable sized deallocation support.
+         AddToCXXFLAGSIfSupported(myenv, '-fsized-deallocation')
+
diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
index 8919fca05a22..a3b83b10ad6e 100644
--- a/pkgs/servers/nosql/mongodb/v4_4.nix
+++ b/pkgs/servers/nosql/mongodb/v4_4.nix
@@ -10,6 +10,7 @@ buildMongoDB {
   sha256 = "sha256-ebg3R6P+tjRvizDzsl7mZzhTfqIaRJPfHBu0IfRvtS8=";
   patches = [
     ./forget-build-dependencies-4-4.patch
+    ./fix-gcc-Wno-exceptions-4.4.patch
    (fetchpatch {
       name = "mongodb-4.4.1-gcc11.patch";
       url = "https://raw.githubusercontent.com/gentoo/gentoo/7168257cad6ea7c4856b01c5703d0ed5b764367c/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch";

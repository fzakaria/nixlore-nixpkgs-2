From: "Nathan Hawkins" <utsl@utsl.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binutils: fix an error handling bug in the Gold linker that breaks linking on musl with some filesystems
Date: Sun, 25 Oct 2020 17:10:38 +0000
Message-ID: <101666.patch.43c411d4fd92@nixpkgs.nixlore.dev>
In-Reply-To: <101666@nixpkgs.nixlore.dev>
References: <101666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101666/commits/43c411d4fd92471a547b091f58df24d9e37ce321
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/default.nix    |  6 ++++++
 .../tools/misc/binutils/gold-fix-fallocate.patch    | 13 +++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/tools/misc/binutils/gold-fix-fallocate.patch

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index b352e63a27cc..821cf9502b86 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -69,6 +69,12 @@ stdenv.mkDerivation {
     # cross-compiling.
     ./always-search-rpath.patch
 
+    # Gold has an error handling bug calling fallocate. Triggers with Musl on a ZFS
+    # filesystem. Glibc has a hack in posix_fallocate that Musl rejects:
+    # https://www.openwall.com/lists/musl/2018/04/26/4
+    # which explains why it only shows up on Musl.
+    ./gold-fix-fallocate.patch
+
   ] ++ lib.optionals (!stdenv.targetPlatform.isVc4)
   [
     # https://sourceware.org/bugzilla/show_bug.cgi?id=22868
diff --git a/pkgs/development/tools/misc/binutils/gold-fix-fallocate.patch b/pkgs/development/tools/misc/binutils/gold-fix-fallocate.patch
new file mode 100644
index 000000000000..3195e7fbee3e
--- /dev/null
+++ b/pkgs/development/tools/misc/binutils/gold-fix-fallocate.patch
@@ -0,0 +1,13 @@
+--- a/gold/output.cc	2020-10-25 15:19:55.610685570 +0000
++++ b/gold/output.cc	2020-10-25 15:56:24.124019659 +0000
+@@ -142,8 +142,8 @@
+ #ifdef HAVE_FALLOCATE
+   {
+     int err = ::fallocate(o, 0, offset, len);
+-    if (err != EINVAL && err != ENOSYS && err != EOPNOTSUPP)
+-      return err;
++    if (err && (errno != EINVAL && errno != ENOSYS && errno != EOPNOTSUPP))
++      return errno;
+   }
+ #endif // defined(HAVE_FALLOCATE)
+ 

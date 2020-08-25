From: "Jaanus Torp" <jaanus@gridio.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing_bcachefs: 5.3 -> 5.7
Date: Tue, 25 Aug 2020 08:12:28 +0000
Message-ID: <96251.patch.a96f55706612@nixpkgs.nixlore.dev>
In-Reply-To: <96251@nixpkgs.nixlore.dev>
References: <96251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96251/commits/a96f55706612a1b81dc37079e919de3ddbc275c6
X-GitHub-Login: jnsaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-testing-bcachefs.nix     | 15 ++++++++-------
 .../filesystems/bcachefs-tools/default.nix      | 17 +++++++++--------
 2 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index 456913c5e6d1..85c390217c40 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -1,13 +1,14 @@
-{ stdenv, buildPackages, fetchgit, fetchpatch, perl, buildLinux, ... } @ args:
+{ stdenv, buildPackages, fetchFromGitHub, fetchpatch, perl, buildLinux, ... } @ args:
 
 buildLinux (args // {
-  version = "5.3.2020.04.04";
-  modDirVersion = "5.3.0";
+  version = "5.7.2020.08.12";
+  modDirVersion = "5.7.0";
 
-  src = fetchgit {
-    url = "https://evilpiepirate.org/git/bcachefs.git";
-    rev = "a27d7265e75f6d65c2b972ce4ac27abfc153c230";
-    sha256 = "0wnjl4xs7073d5ipcsplv5qpcxb7zpfqd5gqvh3mhqc5j3qn816x";
+  src = fetchFromGitHub {
+    owner = "koverstreet";
+    repo = "bcachefs";
+    rev = "86fa1258a3ef59adccdd1534e55ef773b82c4cb7";
+    sha256 = "0g1yd9ga9p0l3hiyvsp9hhzfhvl0h7jzh0rsg6xjf0f001jlfpmb";
   };
 
   extraConfig = "BCACHEFS_FS m";
diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
index 26158b0361d5..a94143c9d42b 100644
--- a/pkgs/tools/filesystems/bcachefs-tools/default.nix
+++ b/pkgs/tools/filesystems/bcachefs-tools/default.nix
@@ -1,17 +1,18 @@
-{ stdenv, fetchgit, pkgconfig, attr, libuuid, libscrypt, libsodium, keyutils
-, liburcu, zlib, libaio, zstd, lz4, valgrind, python3Packages
+{ stdenv, fetchFromGitHub, pkgconfig, attr, libuuid, libscrypt, libsodium, keyutils
+, liburcu, zlib, libaio, libudev, zstd, lz4, valgrind, python3Packages
 , fuseSupport ? false, fuse3 ? null }:
 
 assert fuseSupport -> fuse3 != null;
 
 stdenv.mkDerivation {
   pname = "bcachefs-tools";
-  version = "2020-04-04";
+  version = "2020-08-24";
 
-  src = fetchgit {
-    url = "https://evilpiepirate.org/git/bcachefs-tools.git";
-    rev = "5d6e237b728cfb7c3bf2cb1a613e64bdecbd740d";
-    sha256 = "1syym9k3njb0bk2mg6832cbf6r42z6y8b6hjv7dg4gmv2h7v7l7g";
+  src = fetchFromGitHub {
+    owner = "koverstreet";
+    repo = "bcachefs-tools";
+    rev = "da730dc67c1bd10842c49a1534fe23e0d8fdb4be";
+    sha256 = "0mqa3l9xs2dygiv3cgdzv31i9h92j42b71jwdrh114lb471jvw4l";
   };
 
   postPatch = ''
@@ -29,7 +30,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libuuid libscrypt libsodium keyutils liburcu zlib libaio
-    zstd lz4 python3Packages.pytest
+    zstd lz4 python3Packages.pytest libudev
   ] ++ stdenv.lib.optional fuseSupport fuse3;
 
   doCheck = true;

From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: backport upstream gcc-13 fix
Date: Sun, 21 Aug 2022 20:41:53 +0000
Message-ID: <187787.patch.5846b63b44d5@nixpkgs.nixlore.dev>
In-Reply-To: <187787@nixpkgs.nixlore.dev>
References: <187787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187787/commits/5846b63b44d5e893de9637cd17de8482ef9687d8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change nss build fails on upcoming gcc-13 as:

    FAILED: obj/cpputil/cpputil.databuffer.o
    g++ -MMD -MF obj/cpputil/cpputil.databuffer.o.d -DNSS_FIPS_DISABLED -DNSS_NO_INIT_SUPPORT -DNSS_X86_OR_X64 -DNSS_X86 -DUSE_UTIL_DIRECTLY -DNO_NSPR_10_SUPPORT -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES -DLINUX2_1 -DLINUX -Dlinux -D_DEFAULT_SOURCE -D_BSD_SOURCE -D_POSIX_SOURCE -DSQL_MEASURE_USE_TEMP_DIR -DHAVE_STRERROR -DXP_UNIX -D_REENTRANT -DNDEBUG -I/nix/store/bn4yr99gbgd27h6akdx1ilbif0f9d5nv-nspr-4.34.1-dev/include -I/nix/store/5wy6l06sllan2c2wbhldq3ck868y2k8p-nss-3.68.4/private -I/nix/store/5wy6l06sllan2c2wbhldq3ck868y2k8p-nss-3.68.4/public/nss -fPIC -pipe -ffunction-sections -fdata-sections -m32 -Werror -Wall -Wshadow -O2 -std=c++11  -c ../../cpputil/databuffer.cc -o obj/cpputil/cpputil.databuffer.o
    In file included from ../../cpputil/databuffer.cc:7:
    ../../cpputil/databuffer.h:20:20: error: 'uint8_t' does not name a type
       20 |   DataBuffer(const uint8_t* d, size_t l) : data_(nullptr), len_(0) {
          |                    ^~~~~~~

It's a backport of upstream fix at https://bugzilla.mozilla.org/show_bug.cgi?id=1771273
---
 pkgs/development/libraries/nss/gcc-13.patch | 22 +++++++++++++++++++++
 pkgs/development/libraries/nss/generic.nix  |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/libraries/nss/gcc-13.patch

diff --git a/pkgs/development/libraries/nss/gcc-13.patch b/pkgs/development/libraries/nss/gcc-13.patch
new file mode 100644
index 000000000000..d2929dc20204
--- /dev/null
+++ b/pkgs/development/libraries/nss/gcc-13.patch
@@ -0,0 +1,22 @@
+https://hg.mozilla.org/projects/nss/raw-rev/21e7aaa1f7d94bca15d997e5b4c2329b32fad21a
+--- nss/cpputil/databuffer.h
++++ nss/cpputil/databuffer.h
+@@ -6,16 +6,17 @@
+ 
+ #ifndef databuffer_h__
+ #define databuffer_h__
+ 
+ #include <algorithm>
+ #include <cstring>
+ #include <iomanip>
+ #include <iostream>
++#include <cstdint>
+ 
+ namespace nss_test {
+ 
+ class DataBuffer {
+  public:
+   DataBuffer() : data_(nullptr), len_(0) {}
+   DataBuffer(const uint8_t* d, size_t l) : data_(nullptr), len_(0) {
+     Assign(d, l);
+
diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
index e6d2eae2449c..eba17ea98a9d 100644
--- a/pkgs/development/libraries/nss/generic.nix
+++ b/pkgs/development/libraries/nss/generic.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
       ./85_security_load_3.77+.patch
     )
     ./fix-cross-compilation.patch
+  ] ++ lib.optionals (lib.versionOlder version "3.82") [
+    ./gcc-13.patch
   ];
 
   patchFlags = [ "-p0" ];

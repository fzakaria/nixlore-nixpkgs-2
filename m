From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdf4: simplify javaSupport
Date: Tue, 05 Jul 2022 12:04:35 +0000
Message-ID: <180225.patch.2785e3ca786d@nixpkgs.nixlore.dev>
In-Reply-To: <180225@nixpkgs.nixlore.dev>
References: <180225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180225/commits/2785e3ca786dd16136dd29753021a3144ba0f86f
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For newer versions of JDK, the path to libawt.so does not exist. It can
be omitted and detected by CMake correctly.
---
 pkgs/tools/misc/hdf4/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
index 98cd0cfbdee3..606f06d3405c 100644
--- a/pkgs/tools/misc/hdf4/default.nix
+++ b/pkgs/tools/misc/hdf4/default.nix
@@ -12,9 +12,6 @@
 , javaSupport ? false
 , jdk
 }:
-let
-  javabase = "${jdk}/jre/lib/${jdk.architecture}";
-in
 stdenv.mkDerivation rec {
   pname = "hdf";
   version = "4.2.15";
@@ -84,8 +81,6 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals javaSupport [
     "-DHDF4_BUILD_JAVA=ON"
     "-DJAVA_HOME=${jdk}"
-    "-DJAVA_AWT_LIBRARY=${javabase}/libawt.so"
-    "-DJAVA_JVM_LIBRARY=${javabase}/server/libjvm.so"
   ] ++ lib.optionals szipSupport [
     "-DHDF4_ENABLE_SZIP_ENCODING=ON"
     "-DHDF4_ENABLE_SZIP_SUPPORT=ON"

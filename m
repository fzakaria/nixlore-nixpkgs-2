From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: fix static build
Date: Fri, 21 Jul 2023 07:46:07 +0000
Message-ID: <244630.patch.18d193ad2747@nixpkgs.nixlore.dev>
In-Reply-To: <244630@nixpkgs.nixlore.dev>
References: <244630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244630/commits/18d193ad2747b60d1eeea1593cf18e039109e59e
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 1dc0eda83f67..df0c957c90c0 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -75,7 +75,14 @@ stdenv.mkDerivation rec {
     ++ optional javaSupport "--enable-java"
     ++ optional usev110Api "--with-default-api-version=v110"
     # hdf5 hl (High Level) library is not considered stable with thread safety and should be disabled.
-    ++ optionals threadsafe [ "--enable-threadsafe" "--disable-hl" ];
+    ++ optionals threadsafe [ "--enable-threadsafe" "--disable-hl" ]
+    ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "hdf5_cv_ldouble_to_long_special=no" # disabled except for IBM Power6 Linux
+      "hdf5_cv_long_to_ldouble_special=no" # disabled except for IBM Power6 Linux
+      "hdf5_cv_ldouble_to_llong_accurate=yes" # enabled except for Mac OS 10.4, SGI IRIX64 6.5 and Powerpc Linux using XL compilers
+      "hdf5_cv_llong_to_ldouble_correct=yes" # enabled except Mac OS 10.4 and Powerpc Linux using XL compilers
+      "hdf5_cv_disable_some_ldouble_conv=no" # disabled except for IBM ppc64le
+    ];
 
   patches = [
     # Avoid non-determinism in autoconf build system:

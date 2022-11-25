From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg-config: format
Date: Fri, 25 Nov 2022 11:20:31 +0000
Message-ID: <202831.patch.80bb028142cf@nixpkgs.nixlore.dev>
In-Reply-To: <202831@nixpkgs.nixlore.dev>
References: <202831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202831/commits/80bb028142cf7ad41af0808f6a7e8b646e56196a
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/pkg-config/default.nix         | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index f2721ab952c6..d6c6d9256ada 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -27,15 +27,23 @@ stdenv.mkDerivation rec {
 
   buildInputs = optional (stdenv.isCygwin || stdenv.isDarwin || stdenv.isSunOS) libiconv;
 
-  configureFlags = [ "--with-internal-glib" ]
-    ++ optionals (stdenv.isSunOS) [ "--with-libiconv=gnu" "--with-system-library-path" "--with-system-include-path" "CFLAGS=-DENABLE_NLS" ]
-       # Can't run these tests while cross-compiling
-    ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform)
-       [ "glib_cv_stack_grows=no"
-         "glib_cv_uscore=no"
-         "ac_cv_func_posix_getpwuid_r=yes"
-         "ac_cv_func_posix_getgrgid_r=yes"
-       ];
+  configureFlags = [
+    "--with-internal-glib"
+  ]
+  ++ optionals (stdenv.isSunOS) [
+    "--with-libiconv=gnu"
+    "--with-system-library-path"
+    "--with-system-include-path"
+    "CFLAGS=-DENABLE_NLS"
+  ]
+  # Can't run these tests while cross-compiling
+  ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform)
+    [
+      "glib_cv_stack_grows=no"
+      "glib_cv_uscore=no"
+      "ac_cv_func_posix_getpwuid_r=yes"
+      "ac_cv_func_posix_getgrgid_r=yes"
+    ];
 
   enableParallelBuilding = true;
   doCheck = true;

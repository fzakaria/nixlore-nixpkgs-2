From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure building pkgsCross.aarch64-android-prebuilt.bash
Date: Wed, 08 Dec 2021 04:09:16 +0000
Message-ID: <147084.c988481308@nixpkgs.nixlore.dev>
In-Reply-To: <147084@nixpkgs.nixlore.dev>
References: <147084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147084#issuecomment-988481308
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out the cause of the error. With hardening enabled, bionic uses different header files that use inline functions instead of prototypes, and this causes the `getcwd()` redefinition error. Also, the `pkg-config` package's autoconf script doesn't enable `-Werror=implicit-function-declaration` during `./configure`, but does enable it when compiling, and this causes a build failure because `pthread.h` doesn't contain `pthread_cond_timedwait_monotonic`.

This patch fixes it:
```diff
diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index b0b3115700f..970a39c7ce7 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" "doc" ];
 
+  hardeningDisable = [ "all" ];
+
   # Process Requires.private properly, see
   # http://bugs.freedesktop.org/show_bug.cgi?id=4738, migrated to
   # https://gitlab.freedesktop.org/pkg-config/pkg-config/issues/28
@@ -34,6 +36,7 @@ stdenv.mkDerivation rec {
          "glib_cv_uscore=no"
          "ac_cv_func_posix_getpwuid_r=yes"
          "ac_cv_func_posix_getgrgid_r=yes"
+         "CFLAGS=-Werror=implicit-function-declaration"
        ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index efa90b0499e..c2c8f53b9cf 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     sha256 = "1alv68wplnfdm6mh39hm57060xgssb9vqca4yr1cyva0c342n0fc";
   };
 
-  hardeningDisable = [ "format" ];
+  hardeningDisable = [ "all" ];
 
   outputs = [ "out" "dev" "man" "doc" "info" ];
```

I know this can't be merged as-is because it disables hardening on all platforms instead of just Android, but I don't know enough about Nix yet to figure out the right way to fix this.

Thanks!

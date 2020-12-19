From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use newer libproc.h
Date: Sat, 19 Dec 2020 06:48:53 +0000
Message-ID: <107189.patch.7c71e4b4d66f@nixpkgs.nixlore.dev>
In-Reply-To: <107189@nixpkgs.nixlore.dev>
References: <107189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107189/commits/7c71e4b4d66fe6f89040ab2ef964d8afc90ede0e
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix | 2 +-
 pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix  | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
index 6ebb470145d5..1a927e85f9cb 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
@@ -16,6 +16,7 @@ appleDerivation {
     cp ${Libc_10-9}/include/NSSystemDirectories.h $out/include
 
     # Ugh Apple stopped releasing this stuff so we need an older one...
+    # NOTE: a newer libproc.h is shipped with xnu, we drop this old one.
     cp    ${Libc_old}/include/spawn.h    $out/include
     cp    ${Libc_old}/include/setjmp.h   $out/include
     cp    ${Libc_old}/include/ucontext.h $out/include
@@ -25,7 +26,6 @@ appleDerivation {
 
     mkdir -p $out/include/libkern
     cp ${Libc_old}/include/asl.h                    $out/include
-    cp ${Libc_old}/include/libproc.h                $out/include
     cp ${Libc_old}/include/libkern/OSAtomic.h       $out/include/libkern
     cp ${Libc_old}/include/libkern/OSCacheControl.h $out/include/libkern
   '';
diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
index da2d0c5dc7bf..765e6a5a6e5a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
@@ -98,6 +98,9 @@ appleDerivation ({
     cp EXTERNAL_HEADERS/Availability*.h $out/System/Library/Frameworks/Kernel.framework/Versions/A/Headers/
     cp -r EXTERNAL_HEADERS/corecrypto $out/include
 
+    # FIXME: libproc.h is no longer shipped with Libc, we kidnap the newer one here.
+    cp libsyscall/wrappers/libproc/libproc.h $out/include
+
     # Build the mach headers we crave
     export SRCROOT=$PWD/libsyscall
     export DERIVED_SOURCES_DIR=$out/include

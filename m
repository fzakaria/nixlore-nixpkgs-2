From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bionic: use fetchzip for everything
Date: Fri, 14 May 2021 16:53:27 +0000
Message-ID: <123010.patch.52753af8b3e6@nixpkgs.nixlore.dev>
In-Reply-To: <123010@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010/commits/52753af8b3e649f2c02ec2110fc3bb4954b7ef86
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the hashes of the remaining two archives that used fetchurl broke,
now as good a time as any to switch the remaining fetchurls to fetchzip.
---
 pkgs/os-specific/linux/bionic-prebuilt/default.nix | 14 +++++++-------
 pkgs/os-specific/linux/kernel-headers/default.nix  |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
index 4536067cbf37..920732a2020d 100644
--- a/pkgs/os-specific/linux/bionic-prebuilt/default.nix
+++ b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, fetchurl, fetchzip, pkgs
+{ stdenvNoCC, lib, fetchzip, pkgs
 }:
 let
 
@@ -28,9 +28,10 @@ let
 
   kernelHeaders = pkgs.makeLinuxHeaders {
     version = "android-common-11-5.4";
-    src = fetchurl {
+    src = fetchzip {
       url = "https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz";
-      sha256 = "0ksm1243zm9hsv0a6q9v15jabf2rivsn14kmnm2qw6zk3mjd4jvv";
+      sha256 = "1y7cmlmcr5vdqydd9n785s139yc4aylc3zhqa59xsylmkaf5habk";
+      stripRoot = false;
     };
   };
 
@@ -39,13 +40,12 @@ stdenvNoCC.mkDerivation rec {
   pname = "bionic-prebuilt";
   version = "ndk-release-r23";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz";
-    sha256 = "0cfkwdcb2c9nnlmkx0inbsja3cyiha71nj92lm66m5an70zc3b8q";
+    sha256 = "10z5mp4w0acvjvgxv7wlqa7m70hcyarmjdlfxbd9rwzf4mrsr8d1";
+    stripRoot = false;
   };
 
-  sourceRoot = ".";
-
   NIX_DONT_SET_RPATH = true;
 
   dontConfigure = true;
diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index d9dac5e53a50..9d727838b3fb 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -30,8 +30,6 @@ let
 
     hardeningDisable = lib.optional stdenvNoCC.buildPlatform.isDarwin "format";
 
-    sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isAndroid ".";
-
     makeFlags = [
       "SHELL=bash"
       # Avoid use of runtime build->host compilers for checks. These

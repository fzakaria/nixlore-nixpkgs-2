From: "Tom Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: add aws-crt-cpp
Date: Wed, 20 Oct 2021 05:22:50 +0000
Message-ID: <142300.patch.2347802778f5@nixpkgs.nixlore.dev>
In-Reply-To: <142300@nixpkgs.nixlore.dev>
References: <142300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142300/commits/2347802778f52b077e41cd5766a4ca2eda2422b3
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2302e14b1aaa..c7e509a166ff 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -22,7 +22,7 @@ common =
   , stateDir
   , confDir
   , withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp, libseccomp
-  , withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp
+  , withAWS ? !enableStatic && (stdenv.isLinux || stdenv.isDarwin), aws-sdk-cpp, aws-crt-cpp
   , enableStatic ? stdenv.hostPlatform.isStatic
   , enableDocumentation ? lib.versionOlder version "2.4pre" ||
                           stdenv.hostPlatform == stdenv.buildPlatform
@@ -65,7 +65,8 @@ common =
         ++ lib.optionals is24 [ libarchive gtest lowdown ]
         ++ lib.optional (is24 && stdenv.isx86_64) libcpuid
         ++ lib.optional withLibseccomp libseccomp
-        ++ lib.optional withAWS
+        ++ lib.optionals withAWS [
+            aws-crt-cpp
             ((aws-sdk-cpp.override {
               apis = ["s3" "transfer"];
               customMemoryManagement = false;
@@ -73,7 +74,7 @@ common =
               patches = args.patches or [] ++ [
                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
               ];
-            }));
+            }))];
 
       propagatedBuildInputs = [ boehmgc ];
 

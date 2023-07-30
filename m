From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.34-17265-418a99a62 -> 0.0.35-17543-1dc3ebf89
Date: Sun, 30 Jul 2023 03:01:49 +0000
Message-ID: <246132.patch.65d2e43c6648@nixpkgs.nixlore.dev>
In-Reply-To: <246132@nixpkgs.nixlore.dev>
References: <246132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246132/commits/65d2e43c66483bee65ca977e46087f6e98eba9fb
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 07b0de1f7933..7bff0dfe5304 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -21,8 +21,9 @@
   python3,
   pugixml,
   flatbuffers,
-  llvm_16,
+  llvm_18,
   cubeb,
+  opencv,
   enableDiscordRpc ? false,
   faudioSupport ? true,
   faudio,
@@ -34,10 +35,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "17265-418a99a62";
-  rpcs3Version = "0.0.34-17265-418a99a62";
-  rpcs3Revision = "418a99a62b814b7f831072610c9e7d7b5e90610c";
-  rpcs3Hash = "sha256-NN7gEtt/18JCAHFZNQ8OqpATWx50qXda2Kk7NVq5T9Y=";
+  rpcs3GitVersion = "17543-1dc3ebf89";
+  rpcs3Version = "0.0.35-17543-1dc3ebf89";
+  rpcs3Revision = "1dc3ebf891d29a7cd31c940e4ba8aaf987421bce";
+  rpcs3Hash = "sha256-2pMR1q0QkEG+fxsE7+CST5IBJEDZDR+FoQ8RZUsvcco=";
 
   inherit (qt6Packages)
     qtbase
@@ -80,6 +81,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "USE_SYSTEM_PUGIXML" true)
     (lib.cmakeBool "USE_SYSTEM_FLATBUFFERS" true)
     (lib.cmakeBool "USE_SYSTEM_SDL" true)
+    (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
     (lib.cmakeBool "USE_SDL" true)
     (lib.cmakeBool "WITH_LLVM" true)
     (lib.cmakeBool "BUILD_LLVM" false)
@@ -117,8 +119,9 @@ stdenv.mkDerivation {
       pugixml
       SDL2
       flatbuffers
-      llvm_16
+      llvm_18
       libSM
+      opencv
     ]
     ++ cubeb.passthru.backendLibs
     ++ lib.optional faudioSupport faudio

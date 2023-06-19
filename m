From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2ffi: unstable-2021-06-15 -> unstable-2023-06-08
Date: Mon, 19 Jun 2023 11:13:32 +0000
Message-ID: <238560.patch.a62e6422e62e@nixpkgs.nixlore.dev>
In-Reply-To: <238560@nixpkgs.nixlore.dev>
References: <238560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238560/commits/a62e6422e62e682c4e57de30f0b0174982f079fc
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switching to llvm 15, as that's the new "current" version.
---
 pkgs/development/tools/misc/c2ffi/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
index 6db9557c6e1b..07d76f53bdac 100644
--- a/pkgs/development/tools/misc/c2ffi/default.nix
+++ b/pkgs/development/tools/misc/c2ffi/default.nix
@@ -1,24 +1,25 @@
-{ lib
+{ stdenv
+, lib
 , fetchFromGitHub
 , cmake
-, llvmPackages_11
+, llvmPackages_15
 , unstableGitUpdater
 }:
 
 let
-  c2ffiBranch = "llvm-11.0.0";
-  llvmPackages = llvmPackages_11;
+  c2ffiBranch = "llvm-15.0.0";
+  llvmPackages = llvmPackages_15;
 in
 
 llvmPackages.stdenv.mkDerivation {
   pname = "c2ffi-${c2ffiBranch}";
-  version = "unstable-2021-06-15";
+  version = "unstable-2023-06-08";
 
   src = fetchFromGitHub {
     owner = "rpav";
     repo = "c2ffi";
-    rev = "f50243926a0afb589de1078a073ac08910599582";
-    sha256 = "UstGicFzFY0/Jge5HGYTPwYSnh9OUBY5346ObZYfR54=";
+    rev = "3078cb57ccfa43736aa93720a72f1074034cb37d";
+    sha256 = "sha256-q4TWNJF6mtVUJ/97NSS6Eep2aSYDU5UbOC+wcrBW610";
   };
 
   passthru.updateScript = unstableGitUpdater {
@@ -52,5 +53,6 @@ llvmPackages.stdenv.mkDerivation {
     description = "An LLVM based tool for extracting definitions from C, C++, and Objective C header files for use with foreign function call interfaces";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ attila-lendvai ];
+    meta.broken = stdenv.hostPlatform.isDarwin;
  };
 }

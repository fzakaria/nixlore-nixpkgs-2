From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-cpp: fix build with clang 15+
Date: Fri, 14 Jul 2023 19:37:11 +0000
Message-ID: <243530.patch.0fbbb52510ed@nixpkgs.nixlore.dev>
In-Reply-To: <243530@nixpkgs.nixlore.dev>
References: <243530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243530/commits/0fbbb52510edaa755515a29f3bfd6aa9c31a2b3b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `cmake_modules/ThirdpartyToolchain.cmake`, arrow-cpp
requires Boost 1.81+ when building with newer versions of clang.
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94608ea1f872..1dded90ab74e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20153,7 +20153,11 @@ with pkgs;
 
   arrayfire = darwin.apple_sdk_11_0.callPackage ../development/libraries/arrayfire { };
 
-  arrow-cpp = callPackage ../development/libraries/arrow-cpp { };
+  arrow-cpp = callPackage ../development/libraries/arrow-cpp {
+    # arrow-cpp requires Boost 1.81 or newer when building with clang 15+.
+    boost = if stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion stdenv.cc) "15"
+      then boost18x else boost;
+  };
 
   arrow-glib = callPackage ../development/libraries/arrow-glib { };
 

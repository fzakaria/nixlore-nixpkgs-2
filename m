From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: build with default stdenv
Date: Thu, 15 Oct 2020 07:12:18 +0000
Message-ID: <100558.patch.85e0d375cfe3@nixpkgs.nixlore.dev>
In-Reply-To: <100558@nixpkgs.nixlore.dev>
References: <100558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100558/commits/85e0d375cfe3c9cd354e312df99a7c3df114a3e7
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was required for Nix v2.2.2 which did not build with
libcxx 7. This is no longer required for any current version of Nix.
---
 pkgs/tools/package-management/nix/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2acf5d194e09..e843e655300a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -3,7 +3,6 @@
 , stateDir ? "/nix/var"
 , confDir ? "/etc"
 , boehmgc
-, stdenv, llvmPackages_6
 }:
 
 let
@@ -190,8 +189,6 @@ in rec {
     };
 
     inherit storeDir stateDir confDir boehmgc;
-  } // stdenv.lib.optionalAttrs stdenv.cc.isClang {
-    stdenv = llvmPackages_6.stdenv;
   });
 
   nixUnstable = lib.lowPrio (callPackage common rec {

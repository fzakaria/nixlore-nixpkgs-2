From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.libtapi: Build with libcxxStdenv on non-Darwin
Date: Tue, 23 May 2023 03:22:43 +0000
Message-ID: <233535.patch.4da661862ff5@nixpkgs.nixlore.dev>
In-Reply-To: <233535@nixpkgs.nixlore.dev>
References: <233535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233535/commits/4da661862ff5ffe8191835d283bd497bfa03a745
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes linking in cctools-port which is built with libcxxStdenv.
---
 pkgs/top-level/darwin-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index b6e70772d04a..99e83d41292d 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -216,7 +216,9 @@ impure-cmds // appleSourcePackages // chooseLibs // {
   # As the name says, this is broken, but I don't want to lose it since it's a direction we want to go in
   # libdispatch-broken = callPackage ../os-specific/darwin/swift-corelibs/libdispatch.nix { };
 
-  libtapi = callPackage ../os-specific/darwin/libtapi {};
+  libtapi = callPackage ../os-specific/darwin/libtapi {
+    stdenv = if stdenv.isDarwin then stdenv else pkgs.libcxxStdenv;
+  };
 
   ios-deploy = callPackage ../os-specific/darwin/ios-deploy {};
 

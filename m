From: "Steven Pease" <peasteven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use buildPlatform instead of targetPlatform for unxip instructions
Date: Fri, 16 Oct 2020 06:22:52 +0000
Message-ID: <100687.patch.a128336cf6d0@nixpkgs.nixlore.dev>
In-Reply-To: <100687@nixpkgs.nixlore.dev>
References: <100687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100687/commits/a128336cf6d0e1fac07d81d60f91a003abbd0494
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index a96d72569687..2ce607896b5e 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -1,10 +1,10 @@
-{ requireFile, targetPlatform, lib }:
+{ buildPlatform, requireFile, targetPlatform, lib }:
 
 let requireXcode = version: sha256:
   let
     xip = "Xcode_" + version +  ".xip";
     # TODO(alexfmpe): Find out how to validate the .xip signature in Linux
-    unxip = if targetPlatform.isDarwin
+    unxip = if buildPlatform.isDarwin
             then ''
               open -W ${xip}
               rm -rf ${xip}

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roc-toolkit: fix cross compilation by using scons from buildPackages
Date: Thu, 30 Mar 2023 02:06:33 +0000
Message-ID: <223840.patch.bc40ff368692@nixpkgs.nixlore.dev>
In-Reply-To: <223840@nixpkgs.nixlore.dev>
References: <223840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223840/commits/bc40ff3686921f65262e97181fb5dbb460afd18f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8bf2e05194f..13e04286b4b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11756,7 +11756,7 @@ with pkgs;
   rmtrash = callPackage ../tools/misc/rmtrash { };
 
   roc-toolkit = callPackage ../development/libraries/audio/roc-toolkit {
-    scons = sconsPackages.scons_4_1_0;
+    scons = buildPackages.sconsPackages.scons_4_1_0;
   };
 
   rockbox-utility = libsForQt5.callPackage ../tools/misc/rockbox-utility { };

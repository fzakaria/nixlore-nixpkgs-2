From: "s1341" <s1341@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] The max llvm package should do calculated using ints, not string
Date: Fri, 21 May 2021 22:05:15 +0000
Message-ID: <123934.patch.6e177852ef94@nixpkgs.nixlore.dev>
In-Reply-To: <123934@nixpkgs.nixlore.dev>
References: <123934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123934/commits/6e177852ef94d5004876d55a0f5d74b52a04ff7a
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c28d71dfb63f..08f94a54a587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11224,16 +11224,17 @@ in
     # This returns the minimum suported version for the platform. The
     # assumption is that or any later version is good.
     choose = platform:
-      /**/ if platform.isDarwin then "7"
-      else if platform.isFreeBSD then "7"
-      else if platform.isAndroid then "12"
-      else if platform.isLinux then "7"
-      else if platform.isWasm then "8"
-      else "latest";
+      /**/ if platform.isDarwin then 7
+      else if platform.isFreeBSD then 7
+      else if platform.isAndroid then 12
+      else if platform.isLinux then 7
+      else if platform.isWasm then 8
+      else 11; # latest
     # We take the "max of the mins". Why? Since those are lower bounds of the
     # supported version set, this is like intersecting those sets and then
     # taking the min bound of that.
-    minSupported = lib.max (choose stdenv.hostPlatform) (choose stdenv.targetPlatform);
+    minSupported = toString (lib.trivial.max (choose stdenv.hostPlatform) (choose
+      stdenv.targetPlatform));
   in pkgs.${"llvmPackages_${minSupported}"};
 
   llvmPackages_5 = recurseIntoAttrs (callPackage ../development/compilers/llvm/5 {

From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod: 5.15.27 -> 5.16.15
Date: Sat, 19 Mar 2022 06:02:46 +0000
Message-ID: <164823.patch.dbb4b786eb82@nixpkgs.nixlore.dev>
In-Reply-To: <164823@nixpkgs.nixlore.dev>
References: <164823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164823/commits/dbb4b786eb82ef013414c09cc152e5c59d44e1f6
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-xanmod.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
index b170ec044b05..3aa4ed479dff 100644
--- a/pkgs/os-specific/linux/kernel/linux-xanmod.nix
+++ b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
@@ -1,9 +1,9 @@
 { lib, stdenv, buildLinux, fetchFromGitHub, ... } @ args:
 
 let
-  version = "5.15.27";
+  version = "5.16.15";
   release = "1";
-  suffix = "xanmod${release}-tt";
+  suffix = "xanmod${release}";
 in
 buildLinux (args // rec {
   inherit version;
@@ -13,7 +13,7 @@ buildLinux (args // rec {
     owner = "xanmod";
     repo = "linux";
     rev = modDirVersion;
-    sha256 = "sha256-ycUvTXDKnffxs8FKZJurX2bDr85gMQlSIFD0nST2Q98=";
+    hash = "sha256-Zon8f7rwJ2Wk93e7QYTKf56zWWt4hEORGXv2ZyXJETg=";
   };
 
   structuredExtraConfig = with lib.kernel; {
@@ -60,7 +60,7 @@ buildLinux (args // rec {
   };
 
   extraMeta = {
-    branch = "5.15-tt";
+    branch = "5.16";
     maintainers = with lib.maintainers; [ fortuneteller2k lovesegfault ];
     description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
     broken = stdenv.isAarch64;

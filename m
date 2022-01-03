From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/42] linuxPackages.hid-nintendo: rm src name logic
Date: Mon, 03 Jan 2022 20:17:11 +0000
Message-ID: <153386.patch.83660f917bfd@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/83660f917bfdaa82a8a6344c82286ac8ad616378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-nintendo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
index e9ee88252ea8..24d1861e979c 100644
--- a/pkgs/os-specific/linux/hid-nintendo/default.nix
+++ b/pkgs/os-specific/linux/hid-nintendo/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "1c262xarslicn9ildndl66sf97i5pzwzra54zh2rp11j7kkvvbyr";
   };
 
-  setSourceRoot = ''
-    export sourceRoot=$(pwd)/source/src
+  prePatch = ''
+    cd src
   '';
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   makeFlags = [
     "-C"
     "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "M=$(sourceRoot)"
+    "M=$(PWD)"
   ];
 
   buildFlags = [ "modules" ];

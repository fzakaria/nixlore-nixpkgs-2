From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: 4.16 -> 4.18
Date: Fri, 16 Dec 2022 20:29:51 +0000
Message-ID: <206449.patch.ae8a8790e1b8@nixpkgs.nixlore.dev>
In-Reply-To: <206449@nixpkgs.nixlore.dev>
References: <206449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206449/commits/ae8a8790e1b8757fedfe12d386a8409a53915587
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the coreboot-toolchain with the provided
pkgs/development/tools/misc/coreboot-toolchain/update.sh.
---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 6 +++---
 pkgs/development/tools/misc/coreboot-toolchain/stable.nix  | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 0229aba0f38b..25c13190baf1 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -19,12 +19,12 @@ let
 
     stdenvNoCC.mkDerivation rec {
       pname = "coreboot-toolchain-${arch}";
-      version = "4.16";
+      version = "4.18";
 
       src = fetchgit {
         url = "https://review.coreboot.org/coreboot";
         rev = version;
-        sha256 = "sha256-PCum+IvJ136eZQLovUi9u4xTLLs17MkMP5Oc0/2mMY4=";
+        sha256 = "sha256-vilaYPNW1Ni8z8k1Bxu4ZvbSla/q3xGwS0fEEWxmux4=";
         fetchSubmodules = false;
         leaveDotGit = true;
         postFetch = ''
@@ -70,7 +70,7 @@ let
   );
 in
 
-lib.listToAttrs (map (arch: lib.nameValuePair arch (common arch {})) [
+lib.listToAttrs (map (arch: lib.nameValuePair arch (common arch { })) [
   "i386"
   "x64"
   "arm"
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index 64ee3da1ad92..4975518ea9cd 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -35,10 +35,10 @@
     };
   }
   {
-    name = "acpica-unix2-20211217.tar.gz";
+    name = "acpica-unix2-20220331.tar.gz";
     archive = fetchurl {
-      sha256 = "0521hmaw2zhi0mpgnaf2i83dykfgql4bx98cg7xqy8wmj649z194";
-      url = "https://acpica.org/sites/acpica/files/acpica-unix2-20211217.tar.gz";
+      sha256 = "0yjcl00nnnlw01sz6a1i5d3v75gr17mkbxkxfx2v344al33abk8w";
+      url = "https://acpica.org/sites/acpica/files/acpica-unix2-20220331.tar.gz";
     };
   }
   {

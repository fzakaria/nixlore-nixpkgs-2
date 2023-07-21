From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] buildLinux: pass `KBUILD_IMAGE` to Makefile
Date: Fri, 21 Jul 2023 19:32:03 +0000
Message-ID: <244706.patch.d6964c54d044@nixpkgs.nixlore.dev>
In-Reply-To: <244706@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706/commits/d6964c54d044d10a60ccbcc3204391798838fa9b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asserts that either we have a kernel image target or an non-empty install target.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 0447bbda6bff..7dcb503fae18 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -98,14 +98,16 @@ let
   isModular = config.isYes "MODULES";
 
   kernelConf = stdenv.hostPlatform.linux-kernel;
-  target = kernelConf.target or "vmlinux";
-
   buildDTBs = kernelConf.DTB or false;
 in
 
 assert lib.versionOlder version "5.8" -> libelf != null;
 assert lib.versionAtLeast version "5.8" -> elfutils != null;
 
+# An kernel image target must be explicit as we cannot learn it
+# from the defaults in the different Makefile.
+assert kernelTarget != null || installTargets != [];
+
 stdenv.mkDerivation ({
   pname = "linux";
   inherit version src;
@@ -230,6 +232,7 @@ stdenv.mkDerivation ({
   ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
   ] ++ (kernelConf.makeFlags or [])
+    ++ lib.optional (kernelTarget != null) "KBUILD_IMAGE=${kernelTarget}"
     ++ extraMakeFlags;
 
   karch = stdenv.hostPlatform.linuxArch;

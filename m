From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] lvm2: rename enable_{cmdlib,dmeventd} to enable{Cmdlib,Dmeventd}
Date: Mon, 27 Jul 2020 01:45:10 +0000
Message-ID: <93943.patch.12d32eefede3@nixpkgs.nixlore.dev>
In-Reply-To: <93943@nixpkgs.nixlore.dev>
References: <93943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93943/commits/12d32eefede3f5b5becbb87c6c69bfe1d82cd79d
X-GitHub-Login: piq9117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make this more consistent with how these flags look like in the rest of
nixpkgs.
---
 pkgs/os-specific/linux/lvm2/default.nix | 18 +++++++++---------
 pkgs/top-level/all-packages.nix         |  4 ++--
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 35624f421fa8..a6db883cc2ca 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -5,16 +5,16 @@
 , utillinux
 , libuuid
 , thin-provisioning-tools, libaio
-, enable_cmdlib ? false
-, enable_dmeventd ? false
+, enableCmdlib ? false
+, enableDmeventd ? false
 , udev ? null
 }:
 
 # configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
-assert enable_dmeventd -> enable_cmdlib;
+assert enableDmeventd -> enableCmdlib;
 
 stdenv.mkDerivation rec {
-  pname = "lvm2" + stdenv.lib.optionalString enable_dmeventd "with-dmeventd";
+  pname = "lvm2" + stdenv.lib.optionalString enableDmeventd "with-dmeventd";
   version = "2.03.09";
 
   src = fetchurl {
@@ -31,12 +31,12 @@ stdenv.mkDerivation rec {
     "--with-default-locking-dir=/run/lock/lvm"
     "--with-default-run-dir=/run/lvm"
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-  ] ++ stdenv.lib.optionals (!enable_cmdlib) [
+  ] ++ stdenv.lib.optionals (!enableCmdlib) [
     "--bindir=${placeholder "bin"}/bin"
     "--sbindir=${placeholder "bin"}/bin"
     "--libdir=${placeholder "lib"}/lib"
-  ] ++ stdenv.lib.optional enable_cmdlib "--enable-cmdlib"
-  ++ stdenv.lib.optionals enable_dmeventd [
+  ] ++ stdenv.lib.optional enableCmdlib "--enable-cmdlib"
+  ++ stdenv.lib.optionals enableDmeventd [
     "--enable-dmeventd"
     "--with-dmeventd-pidfile=/run/dmeventd/pid"
     "--with-default-dm-run-dir=/run/dmeventd"
@@ -106,12 +106,12 @@ stdenv.mkDerivation rec {
     "out"
     "dev"
     "man"
-  ] ++ stdenv.lib.optionals (enable_cmdlib != true) [
+  ] ++ stdenv.lib.optionals (enableCmdlib != true) [
     "bin"
     "lib"
   ];
 
-  postInstall = stdenv.lib.optionalString (enable_cmdlib != true) ''
+  postInstall = stdenv.lib.optionalString (enableCmdlib != true) ''
     moveToOutput lib/libdevmapper.so $lib
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33437f2cceab..29d6ef654e58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17521,8 +17521,8 @@ in
 
   lvm2 = callPackage ../os-specific/linux/lvm2 { };
   lvm2_dmeventd = callPackage ../os-specific/linux/lvm2 {
-    enable_dmeventd = true;
-    enable_cmdlib = true;
+    enableDmeventd = true;
+    enableCmdlib = true;
   };
 
   mbpfan = callPackage ../os-specific/linux/mbpfan { };

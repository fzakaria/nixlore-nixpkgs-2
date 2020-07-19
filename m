From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] lvm2: passthru tests
Date: Sun, 19 Jul 2020 11:01:39 +0000
Message-ID: <93465.patch.958366942238@nixpkgs.nixlore.dev>
In-Reply-To: <93465@nixpkgs.nixlore.dev>
References: <93465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93465/commits/9583669422381779ad10eeb75a60bfa310bf03b4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index a6db883cc2ca..8bfdb37360dc 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -8,6 +8,7 @@
 , enableCmdlib ? false
 , enableDmeventd ? false
 , udev ? null
+, nixosTests
 }:
 
 # configure: error: --enable-dmeventd requires --enable-cmdlib to be used as well
@@ -115,6 +116,8 @@ stdenv.mkDerivation rec {
     moveToOutput lib/libdevmapper.so $lib
   '';
 
+  passthru.tests.installer = nixosTests.installer.lvm;
+
   meta = with stdenv.lib; {
     homepage = "http://sourceware.org/lvm2/";
     description = "Tools to support Logical Volume Management (LVM) on Linux";

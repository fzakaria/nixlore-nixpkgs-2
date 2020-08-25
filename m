From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lvm2: link against libblkid
Date: Tue, 25 Aug 2020 12:54:20 +0000
Message-ID: <96278.patch.95a6a6faa07d@nixpkgs.nixlore.dev>
In-Reply-To: <96278@nixpkgs.nixlore.dev>
References: <96278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96278/commits/95a6a6faa07d1b2e2d2bbd40d8f55be839b84932
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dmsetup` requires it and is part of the `extra-utils` derivation used on all NixOS systems.
---
 pkgs/os-specific/linux/lvm2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 7bbd1768c043..2478a0204c55 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -2,7 +2,7 @@
 , fetchpatch
 , fetchurl
 , pkgconfig
-, utillinux
+, utillinuxMinimal
 , libuuid
 , thin-provisioning-tools, libaio
 , enableCmdlib ? false
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ udev libuuid thin-provisioning-tools libaio ];
+  buildInputs = [ udev libuuid thin-provisioning-tools libaio utillinuxMinimal ];
 
   configureFlags = [
     "--disable-readline"

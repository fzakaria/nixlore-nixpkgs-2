From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] lvm2: 2.03.01 -> 2.03.09
Date: Mon, 27 Jul 2020 01:44:56 +0000
Message-ID: <93943.patch.3ca74a976ac0@nixpkgs.nixlore.dev>
In-Reply-To: <93943@nixpkgs.nixlore.dev>
References: <93943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93943/commits/3ca74a976ac0880d06d2a9546aa6a8c77ecc216e
X-GitHub-Login: piq9117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index 9dae5158e1fc..bb06b10c23b5 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -9,17 +9,13 @@
 , udev ? null
 }:
 
-let
-  version = "2.03.01";
-in
-
-{
+stdenv.mkDerivation rec {
   pname = "lvm2" + stdenv.lib.optionalString enable_dmeventd "with-dmeventd";
-  inherit version;
+  version = "2.03.09";
 
   src = fetchurl {
     url = "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz";
-    sha256 = "02sk6p8w3f6fpm1mrsisqfc0jnah4pzimyhm0f7c0phrfjq5hkj2";
+    sha256 = "0xdr9qbqw6kja267wmx6ajnfv1nhw056gpxx9v2qmfh3bj6qnfn0";
   };
 
   nativeBuildInputs = [ pkgconfig ];

From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: Add upstream patches for RISC-V on glibc 2.33
Date: Tue, 11 Jan 2022 01:09:56 +0000
Message-ID: <154367.patch.fd5d3bbe47b1@nixpkgs.nixlore.dev>
In-Reply-To: <154367@nixpkgs.nixlore.dev>
References: <154367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154367/commits/fd5d3bbe47b1eea8dcb12008b8b8de371b32a881
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/fakeroot/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
index c4d3845df803..37131692a11c 100644
--- a/pkgs/tools/system/fakeroot/default.nix
+++ b/pkgs/tools/system/fakeroot/default.nix
@@ -25,6 +25,20 @@ stdenv.mkDerivation rec {
       url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/15b01cf37ff64c487f7440df4e09b090cd93b58f/fakeroot/trunk/fakeroot-1.25.3-glibc-2.33-fix-3.patch";
       sha256 = "sha256-o2Xm4C64Ny9TL8fjsZltjO1CdJ4VGwqZ+LnufVL5Sq8=";
     })
+
+    # Remove when updating
+    (fetchpatch {
+      name = "add-stat-ver-defines-for-ppc64le-riscv64-s390x.patch";
+      url = "https://salsa.debian.org/clint/fakeroot/-/commit/57731fb5071b86d70d5a3e207addaabdde23111e.patch";
+      sha256 = "sha256-vaCjAXxQRxoOoFp2YWkhjFOa/qRSxl2ztBj+p+UA2mM=";
+    })
+
+    # "downstream" patches from Debian
+    # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1001961
+    (fetchpatch {
+      url = "https://salsa.debian.org/clint/fakeroot/-/raw/master/debian/patches/also-wrap-stat-library-call.patch";
+      sha256 = "sha256-C/VU+ktGBDyml/rZ4sllQ+E2PVIGxCWtxnnMMKrB9Fw=";
+    })
   ]
   # patchset from brew
   ++ lib.optionals stdenv.isDarwin [

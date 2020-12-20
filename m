From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.evdi: apply patch for kernel >= 5.9
Date: Sun, 20 Dec 2020 19:26:09 +0000
Message-ID: <107277.patch.3ffb48abc8d1@nixpkgs.nixlore.dev>
In-Reply-To: <107277@nixpkgs.nixlore.dev>
References: <107277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107277/commits/3ffb48abc8d1e0d197bd7835248e6a54d5093fef
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a more conservative backport of
https://github.com/NixOS/nixpkgs/pull/107276, only applying the patch to
get it to build with 5.9, which matches linuxPackages_latest on 20.09.
---
 pkgs/os-specific/linux/evdi/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index c61d2a943618..f9417f3974a1 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
     sha256 = "1yrny6jj9403z0rxbd3nxf49xc4w0rfpl7xsq03pq32pb3vlbqw7";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/DisplayLink/evdi/pull/228.patch";
+      sha256 = "0kj8wqvw784npa9y8n28xy5fsa9xc037m460rja09x7czyd8sgwa";
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   buildInputs = [ kernel libdrm ];
@@ -33,6 +40,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = with licenses; [ lgpl21 gpl2 ];
     homepage = "https://www.displaylink.com/";
-    broken = with kernel; kernelOlder "5" || kernelAtLeast "5.9" || stdenv.isAarch64;
+    broken = with kernel; kernelOlder "5" || stdenv.isAarch64;
   };
 }

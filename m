From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] linuxPackages.ipu6-drivers: Reuse ivsc-driver source
Date: Mon, 13 Mar 2023 14:48:34 +0000
Message-ID: <221002.patch.1272333f1770@nixpkgs.nixlore.dev>
In-Reply-To: <221002@nixpkgs.nixlore.dev>
References: <221002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221002/commits/1272333f177048b0f4ecabc3440c4d73452f6ab4
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the ivsc-driver is packaged as well, we can reuse the source
files.
---
 pkgs/os-specific/linux/ipu6-drivers/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/ipu6-drivers/default.nix b/pkgs/os-specific/linux/ipu6-drivers/default.nix
index d9c291032d5b..155e384a119d 100644
--- a/pkgs/os-specific/linux/ipu6-drivers/default.nix
+++ b/pkgs/os-specific/linux/ipu6-drivers/default.nix
@@ -1,18 +1,10 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, ivsc-driver
 , kernel
 }:
 
-let
-  ivsc-driver = fetchFromGitHub {
-    owner = "intel";
-    repo = "ivsc-driver";
-    rev = "94ecb88b3ac238d9145ac16230d6e0779bb4fd32";
-    hash = "sha256-Q7iyKw4WFSX42E4AtoW/zYRKpknWZSU66V5VPAx6AjA=";
-  };
-in
-
 stdenv.mkDerivation rec {
   pname = "ipu6-drivers";
   version = "unstable-2023-01-17";
@@ -26,9 +18,9 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     cp --no-preserve=mode --recursive --verbose \
-      ${ivsc-driver}/backport-include \
-      ${ivsc-driver}/drivers \
-      ${ivsc-driver}/include \
+      ${ivsc-driver.src}/backport-include \
+      ${ivsc-driver.src}/drivers \
+      ${ivsc-driver.src}/include \
       .
   '';
 

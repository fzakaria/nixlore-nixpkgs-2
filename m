From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.ena: bump 2.8.9 -> 2.9.1
Date: Tue, 19 Sep 2023 00:58:06 +0000
Message-ID: <255995.patch.84860b3edec0@nixpkgs.nixlore.dev>
In-Reply-To: <255995@nixpkgs.nixlore.dev>
References: <255995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255995/commits/84860b3edec0ff2117926502163b16c21b669ded
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes some build issues on newer kernels. Full changelog:
https://github.com/amzn/amzn-drivers/compare/ena_linux_2.8.9...ena_linux_2.9.1
---
 pkgs/os-specific/linux/ena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index cbb78cf8cfc3..e7da060e9206 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, kernel }:
 
 stdenv.mkDerivation rec {
-  version = "2.8.9";
+  version = "2.9.1";
   name = "ena-${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
     rev = "ena_linux_${version}";
-    hash = "sha256-9Csrq9wM7Q99qPj7+NlnQgP6KcciNHMbAAb+Wg7eYAU=";
+    hash = "sha256-+dTRtFVEuoWhYojwBSJ/WASTvC/OjOQpRpmTQF3YQrM=";
   };
 
   hardeningDisable = [ "pic" ];

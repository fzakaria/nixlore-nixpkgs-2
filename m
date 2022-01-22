From: "Rahul Rameshbabu" <robotrahul123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-x11: add GNU which to buildInputs
Date: Sat, 22 Jan 2022 20:17:03 +0000
Message-ID: <156203.patch.db0a6563b1e8@nixpkgs.nixlore.dev>
In-Reply-To: <156203@nixpkgs.nixlore.dev>
References: <156203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156203/commits/db0a6563b1e86d982828b980eff0f65241a167b1
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the runfile to successfully uncompress and extract without
having to fallback to "unpackManually" in "builder.sh"
---
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index ec83b472085d..3b4ed64bda07 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -17,7 +17,7 @@
 }@args:
 
 { lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl
-, kernel ? null, perl, nukeReferences
+, kernel ? null, perl, nukeReferences, which
 , # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
   # Linux.
@@ -93,6 +93,7 @@ let
     libPath = libPathFor pkgs;
     libPath32 = optionalString i686bundled (libPathFor pkgsi686Linux);
 
+    buildInputs = [ which ];
     nativeBuildInputs = [ perl nukeReferences ]
       ++ optionals (!libsOnly) kernel.moduleBuildDependencies;
 

From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radare2: apply patch for CVE-2022-4843
Date: Mon, 09 Jan 2023 23:07:56 +0000
Message-ID: <209963.patch.fc10cbf06aa8@nixpkgs.nixlore.dev>
In-Reply-To: <209963@nixpkgs.nixlore.dev>
References: <209963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209963/commits/fc10cbf06aa8b6a2b12aa185b0dba9c704606d1f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://huntr.dev/bounties/075b2760-66a0-4d38-b3b5-e9934956ab7f/
(cherry picked from commit 2c8cc56ebc06256a4470be99fb923da2799c62f5)
---
 pkgs/development/tools/analysis/radare2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index cd03eb0bab80..b978901078e5 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , buildPackages
 , pkg-config
 , meson
@@ -56,6 +57,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-+/9SeILuDCUaYwPhhN6z3vQFicd1Bh8N/yicZTybR5o=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-4843.patch";
+      url = "https://github.com/radareorg/radare2/commit/842f809d4ec6a12af2906f948657281c9ebc8a24.patch";
+      sha256 = "sha256-asEXW9Ox48w9WQhOA9tleXIvynIjsWb6ItKmFTojgbQ=";
+    })
+  ];
+
   preBuild = ''
     cp -r ${arm64} ../libr/asm/arch/arm/v35arm64/arch-arm64
     chmod -R +w ../libr/asm/arch/arm/v35arm64/arch-arm64

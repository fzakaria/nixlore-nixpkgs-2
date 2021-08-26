From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waifu2x-converter-cpp: Remove obsolete patch
Date: Thu, 26 Aug 2021 00:36:40 +0000
Message-ID: <135725.patch.4f5bc22ad763@nixpkgs.nixlore.dev>
In-Reply-To: <135725@nixpkgs.nixlore.dev>
References: <135725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135725/commits/4f5bc22ad7634b72c71b4795bec496f7a8544d6b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets PNG to true since v5.3, so this is a no-op.
---
 pkgs/tools/graphics/waifu2x-converter-cpp/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
index bffd9ea0378a..338d1511dc5c 100644
--- a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
+++ b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
@@ -13,11 +13,6 @@ stdenv.mkDerivation rec {
     sha256 = "0rv8bnyxz89za6gwk9gmdbaf3j7c1j52mip7h81rir288j35m84x";
   };
 
-  patchPhase = ''
-    # https://github.com/DeadSix27/waifu2x-converter-cpp/issues/123
-    sed -i 's:{"PNG",  false},:{"PNG",  true},:' src/main.cpp
-  '';
-
   buildInputs = [
     ocl-icd opencv3 opencl-headers
   ] ++ lib.optional cudaSupport cudatoolkit;

From: "Joshua Campbell" <joshua.campbell@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-functions-core-tools: refactor
Date: Fri, 29 Oct 2021 05:37:00 +0000
Message-ID: <143568.patch.3459d88f7d60@nixpkgs.nixlore.dev>
In-Reply-To: <143568@nixpkgs.nixlore.dev>
References: <143568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143568/commits/3459d88f7d604adff30ce07606924fd98fd2a61c
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/azure-functions-core-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index cec465e7143b..0b069e336848 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp -prd * $out/bin
+    cp -prd *.dll *.so gozip func $out/bin
     patchelf \
       --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       --set-rpath "${libPath}" "$out/bin/func"

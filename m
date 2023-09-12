From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] HACK
Date: Tue, 12 Sep 2023 18:29:53 +0000
Message-ID: <254801.patch.241793462226@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/2417934622260fda06ac348609ec72d38ab2973d
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index f434d2cb40d8..cf83347047b1 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -231,7 +231,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
 
     # Runtime libraries should need no runtime dependencies on $out
     OUT_HASH="$(echo $out | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
-    sed -i -e "s|$OUT_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
+    sed -i -e "s|$OUT_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)${lib.optionalString stdenv.targetPlatform.isMusl " || true" /* TODO @rhelmot @artemist remove this next time there's a mass rebuild */}
 
     if [ -n "$enableMultilib" ]; then
         moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.so*" "''${!outputLib}"

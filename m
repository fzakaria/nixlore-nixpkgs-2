From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-idris-package: Use patchPhase for consistency
Date: Sun, 28 Nov 2021 16:43:50 +0000
Message-ID: <147731.patch.69f1acd3ecc1@nixpkgs.nixlore.dev>
In-Reply-To: <147731@nixpkgs.nixlore.dev>
References: <147731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147731/commits/69f1acd3ecc1b3879275bf4ecb330cdd7f1735bc
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/build-idris-package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index ac0555636be0..7869c2706999 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -36,9 +36,10 @@ stdenv.mkDerivation ({
   # Some packages use the style
   # opts = -i ../../path/to/package
   # rather than the declarative pkgs attribute so we have to rewrite the path.
-  postPatch = ''
+  patchPhase = ''
     runHook prePatch
     sed -i ${ipkgName}.ipkg -e "/^opts/ s|-i \\.\\./|-i ${idris-with-packages}/libs/|g"
+    runHook postPatch
   '';
 
   buildPhase = ''

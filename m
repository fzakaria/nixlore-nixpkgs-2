From: "Divam" <dfordivam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.exceptions_0_10_4: init at 0.10.4
Date: Thu, 23 Sep 2021 01:44:46 +0000
Message-ID: <139060.patch.f0f5c159b829@nixpkgs.nixlore.dev>
In-Reply-To: <139060@nixpkgs.nixlore.dev>
References: <139060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139060/commits/f0f5c159b829a7b78e998c6de234246509cfeb4a
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix         | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a1e1b6532381..2041c3972d45 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -85104,6 +85104,22 @@ self: {
        license = stdenv.lib.licenses.bsd3;
      }) {};
 
+  "exceptions_0_10_4" = callPackage
+    ({ mkDerivation, base, fail, mtl, stm, template-haskell, transformers
+    , transformers-compat
+    }:
+     mkDerivation {
+       pname = "exceptions";
+       version = "0.10.4";
+       sha256 = "1kw4pmx7j7zwbdwm0dyn9rcs6kp4byfxy48861yxdz6gam1zn2sd";
+       libraryHaskellDepends = [
+         base fail mtl stm template-haskell transformers transformers-compat
+       ];
+       description = "Extensible optionally-pure exceptions";
+       license = stdenv.lib.licenses.bsd3;
+       hydraPlatforms = stdenv.lib.platforms.none;
+     }) {};
+
   "exceptional" = callPackage
     ({ mkDerivation, base, exceptions }:
      mkDerivation {

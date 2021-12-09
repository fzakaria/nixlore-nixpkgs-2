From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agda: don't use the lib fix-point
Date: Thu, 09 Dec 2021 16:43:25 +0000
Message-ID: <149881.patch.e31eeafd64f6@nixpkgs.nixlore.dev>
In-Reply-To: <149881@nixpkgs.nixlore.dev>
References: <149881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149881/commits/e31eeafd64f65f29a9742be5d612a0a546d768fc
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/agda-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 18c32b9a9d92..806a2244dc7e 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -1,6 +1,7 @@
 { pkgs, lib, callPackage, newScope, Agda }:
 
 let
+  nixpkgsLib = lib;
   mkAgdaPackages = Agda: lib.makeScope newScope (mkAgdaPackages' Agda);
   mkAgdaPackages' = Agda: self: let
     callPackage = self.callPackage;
@@ -11,7 +12,7 @@ let
   in {
     inherit mkDerivation;
 
-    lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
+    lib = nixpkgsLib // (import ../build-support/agda/lib.nix { lib = nixpkgsLib; });
 
     agda = withPackages [] // {
       inherit withPackages;

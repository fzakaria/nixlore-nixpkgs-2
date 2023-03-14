From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fixup! b9a7ee3b507622ce6dffbd783c810e6931b431e4
Date: Tue, 14 Mar 2023 03:48:58 +0000
Message-ID: <221109.patch.39ac51bf0f2e@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/39ac51bf0f2e028dc683daf5143c64194f541fb6
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bb2c8926023..e3ece71ff443 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -43,14 +43,11 @@ let
   };
   nixosLib = import ../lib {};
 
-  inherit
-    (nixosLibExperimental)
-    evalModules;
   inherit
     (nixosLib)
     evalSystemConfiguration;
 
-  evalMinimalConfig = module: evalModules { modules = [ module ]; };
+  evalMinimalConfig = module: nixosLibExperimental.evalModules { modules = [ module ]; };
 
   inherit
     (rec {
@@ -192,7 +189,7 @@ in {
   docker-tools-cross = handleTestOn ["x86_64-linux" "aarch64-linux"] ./docker-tools-cross.nix {};
   docker-tools-overlay = handleTestOn ["x86_64-linux"] ./docker-tools-overlay.nix {};
   documize = handleTest ./documize.nix {};
-  documentation = pkgs.callPackage ../modules/misc/documentation/test.nix { inherit evalModules; };
+  documentation = pkgs.callPackage ../modules/misc/documentation/test.nix { inherit (nixosLibExperimental) evalModules; };
   doh-proxy-rust = handleTest ./doh-proxy-rust.nix {};
   dokuwiki = handleTest ./dokuwiki.nix {};
   dolibarr = handleTest ./dolibarr.nix {};

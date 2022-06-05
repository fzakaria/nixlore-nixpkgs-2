From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jl: Use derivation from haskellPackages
Date: Sun, 05 Jun 2022 16:44:45 +0000
Message-ID: <176419.patch.ec952cb4ba22@nixpkgs.nixlore.dev>
In-Reply-To: <176419@nixpkgs.nixlore.dev>
References: <176419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176419/commits/ec952cb4ba22e9d85543d7c1a3c7c9a73d08de32
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jl was recently added to Hackage
---
 pkgs/development/tools/jl/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 1 insertion(+), 25 deletions(-)
 delete mode 100644 pkgs/development/tools/jl/default.nix

diff --git a/pkgs/development/tools/jl/default.nix b/pkgs/development/tools/jl/default.nix
deleted file mode 100644
index 18bb6964adab..000000000000
--- a/pkgs/development/tools/jl/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ mkDerivation, fetchFromGitHub, fetchpatch
-, aeson, aeson-pretty, attoparsec, base, bytestring, conduit, conduit-extra
-, containers, exceptions, mtl, optparse-simple, parsec, scientific, lib
-, text, unordered-containers, vector
-}:
-mkDerivation rec {
-  pname = "jl";
-  version = "0.1.0";
-  sha256 = "15vvn3swjpc5qmdng1fcd8m9nif4qnjmpmxc9hdw5cswzl055lkj";
-  isLibrary = true;
-  isExecutable = true;
-  libraryHaskellDepends = [
-    aeson attoparsec base bytestring containers exceptions mtl parsec
-    scientific text unordered-containers vector
-  ];
-  executableHaskellDepends = [
-    aeson aeson-pretty base bytestring conduit conduit-extra containers
-    mtl optparse-simple text vector
-  ];
-  license = lib.licenses.bsd3;
-  description = "Functional sed for JSON";
-  maintainers = with lib.maintainers; [ fgaz ];
-  homepage = "https://github.com/chrisdone/jl";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98f94a756695..123eb4ce01fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7291,7 +7291,7 @@ with pkgs;
 
   jitterentropy = callPackage ../development/libraries/jitterentropy { };
 
-  jl = haskellPackages.callPackage ../development/tools/jl { };
+  jl = haskellPackages.jl;
 
   jless = callPackage ../development/tools/jless {
     inherit (darwin.apple_sdk.frameworks) AppKit;

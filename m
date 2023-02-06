From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cmsis-pack-manager: 0.5.1 -> 0.4.0
Date: Mon, 06 Feb 2023 15:54:11 +0000
Message-ID: <214954.patch.d61286201d37@nixpkgs.nixlore.dev>
In-Reply-To: <214954@nixpkgs.nixlore.dev>
References: <214954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214954/commits/d61286201d37c7b2d44be7745d6dae241ccc95b9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmsis-pack-manager/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index e3ca8380c659..92ed4362ece8 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -16,12 +16,11 @@
 }:
 let
   pname = "cmsis-pack-manager";
-  version = "0.5.1";
+  version = "0.4.0";
 
   src = fetchPypi {
-    pname = "cmsis_pack_manager";
-    inherit version;
-    sha256 = "sha256-2pKGJlPubR+C4UhdCuMDR9GG2wQOaP6YkMXxeAcaRkk=";
+    inherit pname version;
+    hash = "sha256-NeUG6PFI2eTwq5SNtAB6ZMA1M3z1JmMND29V9/O5sgw=";
   };
 
   native = rustPlatform.buildRustPackage {
@@ -74,5 +73,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/pyocd/cmsis-pack-manager";
     license = licenses.asl20;
     maintainers = with maintainers; [ frogamic sbruder ];
+    broken = stdenv.isDarwin;
   };
 }

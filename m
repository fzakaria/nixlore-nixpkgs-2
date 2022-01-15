From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] wg-netmanager: 0.3.8->0.3.12
Date: Sat, 15 Jan 2022 22:07:46 +0000
Message-ID: <155149.patch.ac5a31e13913@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/ac5a31e139131d7fb2eeac0ce5d472214a4023bf
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wg-netmanager.nix |  2 +-
 pkgs/tools/networking/wg-netmanager/default.nix     | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
index 76ee24223b3f..dfed7a3d5f49 100644
--- a/nixos/modules/services/networking/wg-netmanager.nix
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -31,7 +31,7 @@ in
       serviceConfig = {
         Type = "simple";
         Restart = "on-failure";
-        ExecStart = "${pkgs.wg-netmanager}/bin/wg_netmanager -c ${configFile}";
+        ExecStart = "${cfg.package}/bin/wg_netmanager -c ${configFile}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
 
diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index 1e4809b3e0c1..f9725bd14481 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -2,22 +2,22 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wg-netmanager";
-  version = "0.3.8";
+  version = "0.3.12";
 
   src = fetchFromGitHub {
     owner = "gin66";
     repo = "wg_netmanager";
     rev = "wg_netmanager-v${version}";
-    sha256 = "1fbrgn1hnygfy337r52dhrq8h2lzdr0b675ys738ibiwwm6s558z";
+    sha256 = "0473id4agvq5kbi34q6kx723sbczmzi7m2zfmcgq9rwdks720qq0";
   };
 
   # related to the Cargo.lock file
-  cargoSha256 = "0wj6rlj5iyzgx5xxzd4mmza2kiwfnpyi918w7gb03hqppzd2xkrr";
+  cargoSha256 = "1zcdjgr9z7a5mzhwd6higc4ypga4ny179r3m8g2l09iw820h9xkr";
 
   buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
   # Test 01 tries to create a wireguard interface, which requires sudo.
-  doCheck = false;
+  doCheck = true;
   checkFlags = "--test 02_";
 
   passthru.tests = {
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     description = "Wireguard network manager";
     longDescription = "Wireguard network manager, written in rust, simplifies the setup of wireguard nodes, identifies short connections between nodes residing in the same subnet, identifies unreachable aka dead nodes and maintains the routes between all nodes automatically. To achieve this, wireguard network manager needs to be running on each node.";
     homepage = "https://github.com/gin66/wg_netmanager";
-    license = [ licenses.mit licenses.asl20 licenses.bsd3 licenses.mpl20 ];
+    license = with licenses; [ mit asl20 bsd3 mpl20 ];
     maintainers = with maintainers; [ gin66 ];
     platforms = platforms.linux;
   };

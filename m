From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] wg-netmanager: 0.3.12->0.3.13
Date: Sat, 15 Jan 2022 22:07:50 +0000
Message-ID: <155149.patch.4a110a242396@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/4a110a242396056da5d391563937e3eb694af30c
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wg-netmanager.nix | 2 +-
 pkgs/tools/networking/wg-netmanager/default.nix     | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/wg-netmanager.nix b/nixos/modules/services/networking/wg-netmanager.nix
index 235b6bace0b7..493ff7ceba9f 100644
--- a/nixos/modules/services/networking/wg-netmanager.nix
+++ b/nixos/modules/services/networking/wg-netmanager.nix
@@ -20,7 +20,7 @@ in
       description = "Wireguard network manager";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      path = with pkgs; [ wireguard-tools iproute2 ];
+      path = with pkgs; [ wireguard-tools iproute2 wireguard-go ];
       serviceConfig = {
         Type = "simple";
         Restart = "on-failure";
diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index f9725bd14481..d245b03bc2a7 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -2,23 +2,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wg-netmanager";
-  version = "0.3.12";
+  version = "0.3.13";
 
   src = fetchFromGitHub {
     owner = "gin66";
     repo = "wg_netmanager";
     rev = "wg_netmanager-v${version}";
-    sha256 = "0473id4agvq5kbi34q6kx723sbczmzi7m2zfmcgq9rwdks720qq0";
+    sha256 = "x+94GSA4HXwpwlpqT+nYGOlS1lhW6Q9NRgmfj3pUjrs=";
   };
 
   # related to the Cargo.lock file
-  cargoSha256 = "1zcdjgr9z7a5mzhwd6higc4ypga4ny179r3m8g2l09iw820h9xkr";
+  cargoSha256 = "I0Mz2nh9letGdTcWWsSfXHY/4y0zmLvZwLvUopOf5Sk=";
 
   buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
   # Test 01 tries to create a wireguard interface, which requires sudo.
   doCheck = true;
-  checkFlags = "--test 02_";
+  checkFlags = "--skip device";
 
   passthru.tests = {
   };

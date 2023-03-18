From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperledger-fabric: 2.4.6 -> 2.4.9
Date: Sat, 18 Mar 2023 06:31:45 +0000
Message-ID: <221782.patch.76827e5ec81c@nixpkgs.nixlore.dev>
In-Reply-To: <221782@nixpkgs.nixlore.dev>
References: <221782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221782/commits/76827e5ec81c1ba78acc8c2d45a40528c248ff90
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hyperledger/fabric/releases/tag/v2.4.9
---
 pkgs/tools/misc/hyperledger-fabric/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix                | 4 +---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/hyperledger-fabric/default.nix b/pkgs/tools/misc/hyperledger-fabric/default.nix
index 15bb67d62842..9d13e3f1c393 100644
--- a/pkgs/tools/misc/hyperledger-fabric/default.nix
+++ b/pkgs/tools/misc/hyperledger-fabric/default.nix
@@ -5,20 +5,22 @@
 
 buildGoModule rec {
   pname = "hyperledger-fabric";
-  version = "2.4.6";
+  version = "2.4.9";
 
   src = fetchFromGitHub {
     owner = "hyperledger";
     repo = "fabric";
     rev = "v${version}";
-    sha256 = "sha256-Q0qrDPih3M4YCzjhLFBy51qVvoICwwn1LJf63rYiUUg=";
+    hash = "sha256-tHchOki5xlu87onUCqdK/OQxJ6lcvhlUlLcQM6Fap+A=";
   };
 
-  vendorSha256 = null;
+  vendorHash = null;
 
   postPatch = ''
     # Broken
     rm cmd/peer/main_test.go
+    # Requires network
+    rm cmd/osnadmin/main_test.go
   '';
 
   subPackages = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c73b3258e3d..510341ddab9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30573,9 +30573,7 @@ with pkgs;
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
-  hyperledger-fabric = callPackage ../tools/misc/hyperledger-fabric {
-    buildGoModule = buildGo119Module; # go 1.20 build failure
-  };
+  hyperledger-fabric = callPackage ../tools/misc/hyperledger-fabric { };
 
   hypnotix = callPackage ../applications/video/hypnotix { };
 

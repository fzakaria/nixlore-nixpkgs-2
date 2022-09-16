From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/38] nixos/testing/network.nix: Add network config to specialisations
Date: Fri, 16 Sep 2022 18:45:10 +0000
Message-ID: <191540.patch.1c0b9c4a482b@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/1c0b9c4a482b745040be828eafa8bb6b4e3b2200
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/network.nix | 2 +-
 nixos/lib/testing/nodes.nix   | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 513ec7a14092..04ea9a2bc9f7 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -112,6 +112,6 @@ let
 in
 {
   config = {
-    defaults = { imports = [ networkModule nodeNumberModule ]; };
+    extraBaseModules = { imports = [ networkModule nodeNumberModule ]; };
   };
 }
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index c2d4ad6e61bc..765af2878dfe 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -22,6 +22,7 @@ let
               # when the test framework is used by Nixpkgs NixOS tests.
               nixpkgs.config.allowAliases = false;
             })
+          testModuleArgs.config.extraBaseModules
         ] ++ optional config.minimal ../../modules/testing/minimal-kernel.nix;
     };
 

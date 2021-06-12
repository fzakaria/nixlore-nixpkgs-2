From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/build-vms: fix eval
Date: Sat, 12 Jun 2021 22:48:35 +0000
Message-ID: <126713.patch.b2e59bcf778d@nixpkgs.nixlore.dev>
In-Reply-To: <126713@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713/commits/b2e59bcf778db9be13c675dfc2524962acec2965
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/installer/tools/nixos-build-vms/build-vms.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix b/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix
index ce69b16cffaf..8aedce2fb49c 100644
--- a/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix
+++ b/nixos/modules/installer/tools/nixos-build-vms/build-vms.nix
@@ -9,16 +9,17 @@ let
     imports = [ module ];
   }) (import networkExpr);
 
+  pkgs = import ../../../../.. { inherit system config; };
+
   testing = import ../../../../lib/testing-python.nix {
-    inherit system;
-    pkgs = import ../../../../.. { inherit system config; };
+    inherit system pkgs;
   };
 
   interactiveDriver = (testing.makeTest { inherit nodes; testScript = "start_all(); join_all();"; }).driverInteractive;
 in
 
 
-pkgs.runCommand "nixos-build-vms" ''
+pkgs.runCommand "nixos-build-vms" { nativeBuildInputs = [ pkgs.makeWrapper ]; } ''
   mkdir -p $out/bin
   ln -s ${interactiveDriver}/bin/nixos-test-driver $out/bin/nixos-test-driver
   ln -s ${interactiveDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms

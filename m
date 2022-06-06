From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.allDrivers: Move logic to all-packages.nix
Date: Mon, 06 Jun 2022 17:26:31 +0000
Message-ID: <176581.patch.51224f522f7a@nixpkgs.nixlore.dev>
In-Reply-To: <176581@nixpkgs.nixlore.dev>
References: <176581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176581/commits/51224f522f7a7d3a00ac2da4ceeedeea296cd2ed
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring it in line with release.nix
---
 nixos/tests/all-tests.nix       | 19 ++-----------------
 pkgs/top-level/all-packages.nix |  9 +++++++++
 2 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5ef2a8a82804..0f75548ff6fd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -27,21 +27,7 @@ let
   };
   evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
 
-  allDrivers = getDrivers tests;
-
-  getDrivers = ts:
-    if isDerivation ts
-    then ts.driver or null
-    else if isAttrs ts
-    then recurseIntoAttrs (mapAttrs (k: getDrivers) ts)
-    else null;
-
-  tests = {
-
-  # for typechecking of the scripts and evaluation of
-  # the nodes, without running VMs.
-  inherit allDrivers;
-
+in {
   _3proxy = handleTest ./3proxy.nix {};
   acme = handleTest ./acme.nix {};
   adguardhome = handleTest ./adguardhome.nix {};
@@ -634,5 +620,4 @@ let
   zookeeper = handleTest ./zookeeper.nix {};
   zrepl = handleTest ./zrepl.nix {};
   zsh-history = handleTest ./zsh-history.nix {};
-};
-in tests
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66c78c6783d2..22b477141493 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -133,10 +133,19 @@ with pkgs;
 
   ### Push NixOS tests inside the fixed point
 
+  # See also allTestsForSystem in nixos/release.nix
   nixosTests = import ../../nixos/tests/all-tests.nix {
     inherit pkgs;
     system = stdenv.hostPlatform.system;
     callTest = t: t.test;
+  } // {
+    # for typechecking of the scripts and evaluation of
+    # the nodes, without running VMs.
+    allDrivers = import ../../nixos/tests/all-tests.nix {
+      inherit pkgs;
+      system = stdenv.hostPlatform.system;
+      callTest = t: t.test.driver;
+    };
   };
 
   ### BUILD SUPPORT

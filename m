From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mesa_22: 22.3.5 -> 22.3.6
Date: Sat, 04 Mar 2023 17:37:04 +0000
Message-ID: <219534.patch.c28cdb5d669e@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534/commits/c28cdb5d669edd4d1cc476db4c8e91f1091bdc21
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/pull/217832 but using the new
style of mesa bumps that does not cause rebuilds.
---
 pkgs/development/libraries/mesa/22.3.5.nix |  4 ++++
 pkgs/development/libraries/mesa/22.3.6.nix |  4 ++++
 pkgs/development/libraries/mesa/22.nix     |  4 ----
 pkgs/development/libraries/mesa/23.0.0.nix |  4 ++++
 pkgs/development/libraries/mesa/23.nix     |  4 ----
 pkgs/top-level/all-packages.nix            | 13 +++++++++++--
 6 files changed, 23 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/mesa/22.3.5.nix
 create mode 100644 pkgs/development/libraries/mesa/22.3.6.nix
 delete mode 100644 pkgs/development/libraries/mesa/22.nix
 create mode 100644 pkgs/development/libraries/mesa/23.0.0.nix
 delete mode 100644 pkgs/development/libraries/mesa/23.nix

diff --git a/pkgs/development/libraries/mesa/22.3.5.nix b/pkgs/development/libraries/mesa/22.3.5.nix
new file mode 100644
index 000000000000..41b088c419c4
--- /dev/null
+++ b/pkgs/development/libraries/mesa/22.3.5.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "22.3.5";
+  hash = "sha256-Pu0uyuK8Z0SUVm+qufzJvrIc2ATHuitZoWlPPXI25qk=";
+}
diff --git a/pkgs/development/libraries/mesa/22.3.6.nix b/pkgs/development/libraries/mesa/22.3.6.nix
new file mode 100644
index 000000000000..a7bc51f1e190
--- /dev/null
+++ b/pkgs/development/libraries/mesa/22.3.6.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "22.3.6";
+  hash = "sha256-TsjsZdvbHulETbpylwiQEooZVDpYzwWTG9b1TxJOEX8=";
+}
diff --git a/pkgs/development/libraries/mesa/22.nix b/pkgs/development/libraries/mesa/22.nix
deleted file mode 100644
index 41b088c419c4..000000000000
--- a/pkgs/development/libraries/mesa/22.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./generic.nix {
-  version = "22.3.5";
-  hash = "sha256-Pu0uyuK8Z0SUVm+qufzJvrIc2ATHuitZoWlPPXI25qk=";
-}
diff --git a/pkgs/development/libraries/mesa/23.0.0.nix b/pkgs/development/libraries/mesa/23.0.0.nix
new file mode 100644
index 000000000000..38a7612a5b57
--- /dev/null
+++ b/pkgs/development/libraries/mesa/23.0.0.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "23.0.0";
+  hash = "sha256-AfPP83Y/CeCtq8uAEeSuvGrUj2pN1LrpBP6RhwfSU+Q=";
+}
diff --git a/pkgs/development/libraries/mesa/23.nix b/pkgs/development/libraries/mesa/23.nix
deleted file mode 100644
index 38a7612a5b57..000000000000
--- a/pkgs/development/libraries/mesa/23.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./generic.nix {
-  version = "23.0.0";
-  hash = "sha256-AfPP83Y/CeCtq8uAEeSuvGrUj2pN1LrpBP6RhwfSU+Q=";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 626055cd6707..a9c8b6da95aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22237,14 +22237,23 @@ with pkgs;
   # Default libGLU
   libGLU = mesa_glu;
 
-  mesa_22 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/22.nix {
+  # When a new patch is out, add a new mesa attribute with the exact patch version
+  # Remove old mesa attributes when they're unused. Try to keep the previous version around.
+  mesa_22_3_5 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/22.3.5.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
-  mesa_23 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.nix {
+  mesa_22_3_6 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/22.3.6.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
+  mesa_23_0_0 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.0.0.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
+    inherit (darwin.apple_sdk_11_0.libs) Xplugin;
+  };
+  # Bump this immediately on patches; wait a bit for minor versions
+  mesa_22 = mesa_22_3_6;
+  # Bump this when the next major version is reasonably stable
   mesa = mesa_22;
 
   mesa_glu =  callPackage ../development/libraries/mesa-glu {

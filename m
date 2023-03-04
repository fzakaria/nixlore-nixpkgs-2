From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mesa_23: init at 23.0.0
Date: Sat, 04 Mar 2023 17:37:02 +0000
Message-ID: <219534.patch.819f2938cb79@nixpkgs.nixlore.dev>
In-Reply-To: <219534@nixpkgs.nixlore.dev>
References: <219534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219534/commits/819f2938cb796db97cbe609e2993e62d4669c8ac
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/23.nix | 4 ++++
 pkgs/top-level/all-packages.nix        | 4 ++++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/development/libraries/mesa/23.nix

diff --git a/pkgs/development/libraries/mesa/23.nix b/pkgs/development/libraries/mesa/23.nix
new file mode 100644
index 000000000000..38a7612a5b57
--- /dev/null
+++ b/pkgs/development/libraries/mesa/23.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "23.0.0";
+  hash = "sha256-AfPP83Y/CeCtq8uAEeSuvGrUj2pN1LrpBP6RhwfSU+Q=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ebb6fe4bf56..626055cd6707 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22241,6 +22241,10 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
+  mesa_23 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
+    inherit (darwin.apple_sdk_11_0.libs) Xplugin;
+  };
   mesa = mesa_22;
 
   mesa_glu =  callPackage ../development/libraries/mesa-glu {

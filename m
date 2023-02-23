From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mesa_23: init at 23.0.1
Date: Thu, 23 Feb 2023 17:59:07 +0000
Message-ID: <217883.patch.c4752a1631e4@nixpkgs.nixlore.dev>
In-Reply-To: <217883@nixpkgs.nixlore.dev>
References: <217883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217883/commits/c4752a1631e46bde11bf8038f30e067c39b97cd4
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
index 000000000000..0c44d72da7dc
--- /dev/null
+++ b/pkgs/development/libraries/mesa/23.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "23.0.1";
+  hash = "sha256-6OWGhWtViTq66b3NuYtBwIHZCbsfrzcubnJiMHvzSt8=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c497dd755caf..c383f5f8a0db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22509,6 +22509,10 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
+  mesa_23 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
+    inherit (darwin.apple_sdk_11_0.libs) Xplugin;
+  };
   mesa = mesa_22;
 
   mesa_glu =  callPackage ../development/libraries/mesa-glu {

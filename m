From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa_23: 23.0.1 -> 23.0.2
Date: Fri, 07 Apr 2023 18:02:16 +0000
Message-ID: <225192.patch.8f38c4a16806@nixpkgs.nixlore.dev>
In-Reply-To: <225192@nixpkgs.nixlore.dev>
References: <225192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225192/commits/8f38c4a16806833b29346e2484a53ff4f5baa47d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/23.0.1.nix  | 4 ----
 pkgs/development/libraries/mesa/23.0.2.nix  | 4 ++++
 pkgs/development/libraries/mesa/generic.nix | 2 +-
 pkgs/top-level/all-packages.nix             | 4 ++--
 4 files changed, 7 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/development/libraries/mesa/23.0.1.nix
 create mode 100644 pkgs/development/libraries/mesa/23.0.2.nix

diff --git a/pkgs/development/libraries/mesa/23.0.1.nix b/pkgs/development/libraries/mesa/23.0.1.nix
deleted file mode 100644
index 0c44d72da7dc..000000000000
--- a/pkgs/development/libraries/mesa/23.0.1.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./generic.nix {
-  version = "23.0.1";
-  hash = "sha256-6OWGhWtViTq66b3NuYtBwIHZCbsfrzcubnJiMHvzSt8=";
-}
diff --git a/pkgs/development/libraries/mesa/23.0.2.nix b/pkgs/development/libraries/mesa/23.0.2.nix
new file mode 100644
index 000000000000..acbe8a08fac5
--- /dev/null
+++ b/pkgs/development/libraries/mesa/23.0.2.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "23.0.2";
+  hash = "sha256-G30zmfxvFvAwNh+SXTPrx2AMv5gJRYL1R3W2oRgFKec=";
+}
diff --git a/pkgs/development/libraries/mesa/generic.nix b/pkgs/development/libraries/mesa/generic.nix
index b60533ca39a8..905308e38614 100644
--- a/pkgs/development/libraries/mesa/generic.nix
+++ b/pkgs/development/libraries/mesa/generic.nix
@@ -1,4 +1,4 @@
-{ version, hash }:
+{ version, hash ? "" }:
 
 { stdenv, lib, fetchurl
 , meson, pkg-config, ninja
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9b205ef0918..e31e2674c929 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22520,13 +22520,13 @@ with pkgs;
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
-  mesa_23_0_1 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.0.1.nix {
+  mesa_23_0_2 = darwin.apple_sdk_11_0.callPackage ../development/libraries/mesa/23.0.2.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) OpenGL;
     inherit (darwin.apple_sdk_11_0.libs) Xplugin;
   };
   # Bump this immediately on patches; wait a bit for minor versions
   mesa_22 = mesa_22_3_7;
-  mesa_23 = mesa_23_0_1;
+  mesa_23 = mesa_23_0_2;
   # Bump on staging only, tonnes of packages depend on it.
   # See https://github.com/NixOS/nixpkgs/issues/218232
   # Major versions should be bumped when they have proven to be reasonably stable

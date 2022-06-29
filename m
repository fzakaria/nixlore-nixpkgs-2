From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: move rust-bindgen-kernel to linux-kernels
Date: Wed, 29 Jun 2022 15:07:09 +0000
Message-ID: <179581.patch.6928a9037ac1@nixpkgs.nixlore.dev>
In-Reply-To: <179581@nixpkgs.nixlore.dev>
References: <179581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179581/commits/6928a9037ac12d452dac26ad34f0e412f23e7518
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for a better differentiation, in case different kernel
versions end up needing different `rust-bindgen` versions.
---
 pkgs/top-level/all-packages.nix  | 5 -----
 pkgs/top-level/linux-kernels.nix | 5 +++++
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4ad18e99f03..2ee76dcd29e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14018,11 +14018,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  rust-bindgen-kernel-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped-kernel.nix {};
-  rust-bindgen-kernel = callPackage ../development/tools/rust/bindgen {
-    rust-bindgen-unwrapped = rust-bindgen-kernel-unwrapped;
-  };
-
   rust-script = callPackage ../development/tools/rust/rust-script { };
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fe8969b43add..cbf12b004933 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -438,6 +438,11 @@ in {
 
     rr-zen_workaround = callPackage ../development/tools/analysis/rr/zen_workaround.nix { };
 
+    rust-bindgen-kernel-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped-kernel.nix {};
+    rust-bindgen-kernel = callPackage ../development/tools/rust/bindgen {
+      rust-bindgen-unwrapped = rust-bindgen-kernel-unwrapped;
+    };
+
     sysdig = callPackage ../os-specific/linux/sysdig {};
 
     systemtap = callPackage ../development/tools/profiling/systemtap { };

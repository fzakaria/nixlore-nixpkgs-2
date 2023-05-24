From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Wed, 24 May 2023 15:16:52 +0000
Message-ID: <233838.patch.4d9e8f151295@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838/commits/4d9e8f1512955c83ddc38377eb6381712815b843
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the version that Linux currently requires for Rust support. As
Linux will likely change which version they require, we package it
with an explicit version.
---
 .../rust/bindgen/unwrapped-0_56-kernel.nix    | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/rust/bindgen/unwrapped-0_56-kernel.nix

diff --git a/pkgs/development/tools/rust/bindgen/unwrapped-0_56-kernel.nix b/pkgs/development/tools/rust/bindgen/unwrapped-0_56-kernel.nix
new file mode 100644
index 000000000000..1fc622b95ad4
--- /dev/null
+++ b/pkgs/development/tools/rust/bindgen/unwrapped-0_56-kernel.nix
@@ -0,0 +1,21 @@
+{ fetchFromGitHub, rust-bindgen-unwrapped }:
+
+rust-bindgen-unwrapped.overrideAttrs (old: rec {
+  version = "0.56.0";
+
+  # The version we need can't be fetched via fetchCrate yet, because
+  # only version from 0.61.0 upwards exist on crates.io.
+  src = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "rust-bindgen";
+    rev = "v${version}";
+    sha256 = "bqAQrECDz8WMM5wAsAcmZlbeGZ8ngpakvpC1W/AKfCU=";
+  };
+
+  cargoDeps = old.cargoDeps.overrideAttrs (_: {
+    inherit src;
+
+    name = "${old.pname}-${version}-vendor.tar.gz";
+    outputHash = "17hxpakwpxp2nva0bk621h7bn9zjlr5jx3d3m82ncgai44hg77cp";
+  });
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e08cfb6996..91f0fc65c3ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16545,6 +16545,13 @@ with pkgs;
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+
+  # These bindgen versions are for the Linux kernel build.
+  rust-bindgen-0_56-kernel-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped-0_56-kernel.nix {};
+  rust-bindgen-0_56-kernel = callPackage ../development/tools/rust/bindgen {
+    rust-bindgen-unwrapped = rust-bindgen-0_56-kernel-unwrapped;
+  };
+
   rust-script = callPackage ../development/tools/rust/rust-script { };
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;

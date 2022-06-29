From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust-bindgen: add the version the linux kernel wants
Date: Wed, 29 Jun 2022 15:07:08 +0000
Message-ID: <179581.patch.4f26e2b793b7@nixpkgs.nixlore.dev>
In-Reply-To: <179581@nixpkgs.nixlore.dev>
References: <179581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179581/commits/4f26e2b793b7eb56e20dae40a418f2208303aee5
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/bindgen/unwrapped-kernel.nix   | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/rust/bindgen/unwrapped-kernel.nix

diff --git a/pkgs/development/tools/rust/bindgen/unwrapped-kernel.nix b/pkgs/development/tools/rust/bindgen/unwrapped-kernel.nix
new file mode 100644
index 000000000000..f3d7634e1048
--- /dev/null
+++ b/pkgs/development/tools/rust/bindgen/unwrapped-kernel.nix
@@ -0,0 +1,21 @@
+{ fetchFromGitHub, rust-bindgen-unwrapped, clang_13 }:
+
+(rust-bindgen-unwrapped.override {
+  clang = clang_13;
+}).overrideAttrs (old: rec {
+  version = "0.56.0";
+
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
index a9d2526d8c96..a4ad18e99f03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14017,6 +14017,12 @@ with pkgs;
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+
+  rust-bindgen-kernel-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped-kernel.nix {};
+  rust-bindgen-kernel = callPackage ../development/tools/rust/bindgen {
+    rust-bindgen-unwrapped = rust-bindgen-kernel-unwrapped;
+  };
+
   rust-script = callPackage ../development/tools/rust/rust-script { };
   rustup = callPackage ../development/tools/rust/rustup {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;

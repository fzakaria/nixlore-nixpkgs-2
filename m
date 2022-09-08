From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldproxy: init at 0.3.2
Date: Thu, 08 Sep 2022 06:59:20 +0000
Message-ID: <190267.patch.faf8f3cc6011@nixpkgs.nixlore.dev>
In-Reply-To: <190267@nixpkgs.nixlore.dev>
References: <190267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190267/commits/faf8f3cc6011ab9eaf1a2a00c312c5f9bcc66614
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../tools/rust/ldproxy/default.nix            | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/rust/ldproxy/default.nix

diff --git a/pkgs/development/tools/rust/ldproxy/default.nix b/pkgs/development/tools/rust/ldproxy/default.nix
new file mode 100644
index 000000000000..8d058b83f534
--- /dev/null
+++ b/pkgs/development/tools/rust/ldproxy/default.nix
@@ -0,0 +1,33 @@
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev, stdenv }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ldproxy";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "esp-rs";
+    repo = "embuild";
+    rev = "${pname}-v${version}";
+    sha256 = "sha256-CPMcFzfP/l1g04sBLWj2pY76F94mNsr1RGom1sfY23I=";
+  };
+
+  buildAndTestSubdir = "ldproxy";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  cargoSha256 = "sha256-u4G5LV/G6Iu3FUeY2xdeXgVdiXLpGIC2UUYbUr0w3n0=";
+
+  meta = with lib; {
+    description = "Build support for embedded Rust: Cargo integration with other embedded build ecosystems & tools, like PlatformIO, CMake and kconfig";
+    homepage = "https://github.com/esp-rs/embuild";
+    license = with licenses; [ mit /* or */ asl20 ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6ff2f9b031c..05906b09bef5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19003,6 +19003,8 @@ with pkgs;
 
   ldb = callPackage ../development/libraries/ldb { };
 
+  ldproxy = callPackage ../development/tools/rust/ldproxy { };
+
   lensfun = callPackage ../development/libraries/lensfun {};
 
   lesstif = callPackage ../development/libraries/lesstif { };

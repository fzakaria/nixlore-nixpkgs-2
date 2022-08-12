From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-feature-set: init at 0.5.0
Date: Fri, 12 Aug 2022 07:03:35 +0000
Message-ID: <186240.patch.37bd707a150c@nixpkgs.nixlore.dev>
In-Reply-To: <186240@nixpkgs.nixlore.dev>
References: <186240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186240/commits/37bd707a150c918585c51ce493074b2d9d488ee9
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../tools/rust/cargo-feature-set/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-feature-set/default.nix

diff --git a/pkgs/development/tools/rust/cargo-feature-set/default.nix b/pkgs/development/tools/rust/cargo-feature-set/default.nix
new file mode 100644
index 000000000000..0b282520f23d
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-feature-set/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-feature-set";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "badboy";
+    repo = "cargo-feature-set";
+    rev = "v${version}";
+    sha256 = "sha256-hKdH+vWtigKtD1rgnOEEULZ9dxh/U/QALmocxOJdEG4=";
+  };
+
+  cargoSha256 = "sha256-J7iJ//9q785jGaL143jxbhvr8UWBk7NN8S3Hh65dieA=";
+
+  meta = with lib; {
+    description = "Extract the features for every compiled crate from cargo metadata";
+    homepage = "https://github.com/badboy/cargo-feature-set";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88972b7086f7..872d92d3665c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16506,6 +16506,8 @@ with pkgs;
     inherit (linuxPackages) perf;
   };
 
+  cargo-feature-set = callPackage ../development/tools/rust/cargo-feature-set { };
+
   defaultCrateOverrides = callPackage ../build-support/rust/default-crate-overrides.nix { };
 
   cargo-about = callPackage ../development/tools/rust/cargo-about { };

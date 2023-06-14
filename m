From: "Adrian Groh" <adrian.groh@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pfetch-rs: init at 2.7.0
Date: Wed, 14 Jun 2023 20:14:17 +0000
Message-ID: <237819.patch.4424f3c9a03d@nixpkgs.nixlore.dev>
In-Reply-To: <237819@nixpkgs.nixlore.dev>
References: <237819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237819/commits/4424f3c9a03d80e95d5e66b29a465c0833a9a035
X-GitHub-Login: Gobidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new package for pfetch-rs, a rewrite of the pfetch system information tool in Rust
---
 pkgs/tools/misc/pfetch-rs/default.nix | 29 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/pfetch-rs/default.nix

diff --git a/pkgs/tools/misc/pfetch-rs/default.nix b/pkgs/tools/misc/pfetch-rs/default.nix
new file mode 100644
index 000000000000..4ceed388cd4b
--- /dev/null
+++ b/pkgs/tools/misc/pfetch-rs/default.nix
@@ -0,0 +1,29 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pfetch-rs";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "Gobidev";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-KNd6EKYxuSNvWXNERZ+ZGq3HzRbE75LZPcAlfB4Aoyw=";
+  };
+
+  cargoHash = "sha256-Zxtf1OPsafm/BexDsHKb4Ei/ca3Nxz7c/U/A0AnAAI4=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.DisplayServices
+  ];
+
+
+  meta = with lib; {
+    description = "A rewrite of the pfetch system information tool in Rust";
+    homepage = "https://github.com/Gobidev/pfetch-rs";
+    changelog = "https://github.com/Gobidev/pfetch-rs/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gobidev ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e76899a0df..a591c9f70e2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11335,6 +11335,8 @@ with pkgs;
 
   pfetch = callPackage ../tools/misc/pfetch { };
 
+  pfetch-rs = callPackage ../tools/misc/pfetch-rs { };
+
   pfstools = libsForQt5.callPackage ../tools/graphics/pfstools { };
 
   phoc = callPackage ../applications/misc/phoc { };

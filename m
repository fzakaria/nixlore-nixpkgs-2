From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: init at 0.9.5
Date: Tue, 22 Feb 2022 13:32:02 +0000
Message-ID: <161368.patch.5d37131e4e4c@nixpkgs.nixlore.dev>
In-Reply-To: <161368@nixpkgs.nixlore.dev>
References: <161368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161368/commits/5d37131e4e4c08ce9bb41b14b2e669bc78aa232a
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-nextest/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-nextest/default.nix

diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
new file mode 100644
index 000000000000..99f3cb3e36c3
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-nextest/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchCrate, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-nextest";
+  version = "0.9.5";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-uW9GenS/yf5mdu97/pbfaoR9mGh1kIX+sUYRvIIGBjw=";
+  };
+
+  cargoSha256 = "sha256-A7EWzk5x0S0RP/O8Jhliq3KuaV0OEci160KQisaj0RI=";
+  cargoDepsName = pname;
+
+  meta = with lib; {
+    description = "A next-generation test runner for Rust";
+    homepage = "https://nexte.st";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jacg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f0df4384763..9d58e1cc6a17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13202,6 +13202,7 @@ with pkgs;
   cargo-msrv = callPackage ../development/tools/rust/cargo-msrv {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+  cargo-nextest = callPackage ../development/tools/rust/cargo-nextest { };
   cargo-play = callPackage ../development/tools/rust/cargo-play { };
   cargo-raze = callPackage ../development/tools/rust/cargo-raze {
     inherit (darwin.apple_sdk.frameworks) Security;

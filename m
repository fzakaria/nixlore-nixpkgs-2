From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vet: init at 0.1.0
Date: Mon, 13 Jun 2022 13:03:18 +0000
Message-ID: <177516.patch.fba622c8a27e@nixpkgs.nixlore.dev>
In-Reply-To: <177516@nixpkgs.nixlore.dev>
References: <177516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177516/commits/fba622c8a27e2fc81d148c6d80becb19f90b7bbe
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-vet/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-vet/default.nix

diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
new file mode 100644
index 000000000000..44b79258e436
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-vet/default.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, Security
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-vet";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = pname;
+    rev = "56b7ce0286944207056435860bef4a67a8c8d881";
+    sha256 = "sha256-5zs+w9hnx+aQdBfuUJ/68feZoMAqBV84yFmOIsPim7c=";
+  };
+  cargoSha256 = "sha256-+PV2+hFIC5C2KrPYJ8zGZZk+yNPU5TByhyLU6cgoJQA=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ Security ];
+
+  # the tests simply run the cli which requires a lot of networking
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://mozilla.github.io/cargo-vet/";
+    description = "Supply-chain security tool for rust";
+    longDescription = ''
+      cargo-vet allows that teams to perform relatively-cheap audits, document
+      them in a structured way, and make that information available to others.
+    '';
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed9894e4516b..2bb3d4442d7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13896,6 +13896,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security SystemConfiguration;
   };
   cargo-valgrind = callPackage ../development/tools/rust/cargo-valgrind { };
+  cargo-vet = callPackage ../development/tools/rust/cargo-vet {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
   cargo-watch = callPackage ../development/tools/rust/cargo-watch {
     inherit (darwin.apple_sdk.frameworks) CoreServices Foundation;
   };

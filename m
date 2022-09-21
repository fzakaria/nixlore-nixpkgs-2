From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vet: init at 0.3.0
Date: Wed, 21 Sep 2022 19:09:29 +0000
Message-ID: <192284.patch.0e1b0bdfa89f@nixpkgs.nixlore.dev>
In-Reply-To: <192284@nixpkgs.nixlore.dev>
References: <192284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192284/commits/0e1b0bdfa89f458bb03156bb9b65daa5d81ca32c
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-vet/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-vet/default.nix

diff --git a/pkgs/development/tools/rust/cargo-vet/default.nix b/pkgs/development/tools/rust/cargo-vet/default.nix
new file mode 100644
index 000000000000..638bc0bdea22
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-vet/default.nix
@@ -0,0 +1,29 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-vet";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = pname;
+    rev = "0.3";
+    sha256 = "sha256-m+2Rbaa7wtzdUyl8VzrGsxtZPhQMwlrx6okhc4zZNsI=";
+  };
+
+  cargoSha256 = "sha256-2Ri/CvTZ/RQqxHSgl05kaCbg0ATJapaFEF6y8fWGSwM=";
+
+  buildInputs = lib.optional stdenv.isDarwin Security;
+
+  # the test_project tests require internet access
+  checkFlags = [
+    "--skip=test_project"
+  ];
+
+  meta = with lib; {
+    description = "A tool to help projects ensure that third-party Rust dependencies have been audited by a trusted source";
+    homepage = "https://mozilla.github.io/cargo-vet";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ figsoda jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 049dac6838eb..9ebdc428a2f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14747,6 +14747,9 @@ with pkgs;
   cargo-tauri = callPackage ../development/tools/rust/cargo-tauri { };
 
   cargo-valgrind = callPackage ../development/tools/rust/cargo-valgrind { };
+  cargo-vet = callPackage ../development/tools/rust/cargo-vet {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
   cargo-wasi = callPackage ../development/tools/rust/cargo-wasi {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

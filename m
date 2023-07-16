From: "Roman Timushev" <rtimush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protofetch: init at 0.0.28
Date: Sun, 16 Jul 2023 11:46:34 +0000
Message-ID: <243792.patch.0b590f72befa@nixpkgs.nixlore.dev>
In-Reply-To: <243792@nixpkgs.nixlore.dev>
References: <243792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243792/commits/0b590f72befa1804ed03ab48934582748e777c06
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/protofetch/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/protofetch/default.nix

diff --git a/pkgs/development/tools/protofetch/default.nix b/pkgs/development/tools/protofetch/default.nix
new file mode 100644
index 000000000000..de384e9ca907
--- /dev/null
+++ b/pkgs/development/tools/protofetch/default.nix
@@ -0,0 +1,26 @@
+{ lib, rustPlatform, fetchCrate, pkg-config, libgit2, openssl, zlib, stdenv
+, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "protofetch";
+  version = "0.0.28";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-1DiiBJxdtedfe9uaswcDjK+RkEXxs9n3EPX2ibc2Kis=";
+  };
+
+  cargoHash = "sha256-ytJK14JV9ZzZiygwgeDRpfb8F6unQFQWSaKD0u70QTo=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 openssl zlib ]
+    ++ lib.optionals stdenv.isDarwin [ Security ];
+
+  meta = with lib; {
+    description = "A source dependency management tool for Protobuf";
+    homepage = "https://crates.io/crates/protofetch";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rtimush ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d5029170dc9..a71e333bc902 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -786,6 +786,10 @@ with pkgs;
 
   protoc-gen-validate = callPackage ../development/tools/protoc-gen-validate { };
 
+  protofetch = callPackage ../development/tools/protofetch {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   protolint = callPackage ../development/tools/protolint { };
 
   ptags = callPackage ../development/tools/misc/ptags { };

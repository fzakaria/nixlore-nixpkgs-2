From: "harmless-tech" <28830529+harmless-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-prebuilt: init at 0.4.1
Date: Wed, 08 Mar 2023 10:01:40 +0000
Message-ID: <220124.patch.c7bcdba03f38@nixpkgs.nixlore.dev>
In-Reply-To: <220124@nixpkgs.nixlore.dev>
References: <220124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220124/commits/c7bcdba03f3815cc2cbd91e81ce85047db2acf5d
X-GitHub-Login: harmless-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reb

cargo-prebuilt: init at 0.4.1

reb

fix
---
 .../tools/rust/cargo-prebuilt/default.nix     | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-prebuilt/default.nix

diff --git a/pkgs/development/tools/rust/cargo-prebuilt/default.nix b/pkgs/development/tools/rust/cargo-prebuilt/default.nix
new file mode 100644
index 000000000000..76d85a58fc32
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-prebuilt/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchCrate
+, rustPlatform
+, perl
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-prebuilt";
+  version = "0.4.1";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-IbOoJ0iMlPD9hrRAT7b5mfF2ILrk1JU+J14K5kbAukU=";
+  };
+
+  cargoHash = "sha256-IPjkkrRw0brfe2YnLP3lXbduhZCwpB7zFISbuqws5hE=";
+
+  nativeBuildInputs = [ perl ];
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  meta = with lib; {
+    description = "A tool to install prebuilt binaries of rust crates";
+    homepage = "https://github.com/crow-rest/cargo-prebuilt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ harmless-tech ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7bf9420b3d6..6f4a195de8d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16096,6 +16096,7 @@ with pkgs;
   };
   cargo-play = callPackage ../development/tools/rust/cargo-play { };
   cargo-profiler = callPackage ../development/tools/rust/cargo-profiler { };
+  cargo-prebuilt = callPackage ../development/tools/rust/cargo-prebuilt { };
   cargo-raze = callPackage ../development/tools/rust/cargo-raze {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

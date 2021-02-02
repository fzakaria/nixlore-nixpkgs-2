From: "Akshat Agarwal" <humancalico@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-edit: init at 0.7.0
Date: Tue, 02 Feb 2021 07:50:37 +0000
Message-ID: <111631.patch.c7ba4c413474@nixpkgs.nixlore.dev>
In-Reply-To: <111631@nixpkgs.nixlore.dev>
References: <111631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111631/commits/c7ba4c413474a433f7931c5d70446b8ed0209a52
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-edit/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-edit/default.nix

diff --git a/pkgs/development/tools/rust/cargo-edit/default.nix b/pkgs/development/tools/rust/cargo-edit/default.nix
new file mode 100644
index 000000000000..254a3d58f8e2
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-edit/default.nix
@@ -0,0 +1,30 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-edit";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "killercup";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0mx01h2zv7mpyi8s1545b7hjxn9aslzpbngrq4ii9rfqznz3r8k9";
+  };
+
+  cargoSha256 = "sha256-zlYYW1obLBbpCdHaGHZc4jSQIu1zf2ibl7H/c0nxOsA=";
+
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl  ]
+    ++ lib.optionals stdenv.isDarwin [ Security libiconv curl ];
+
+  meta = with lib; {
+    description =
+      "A utility for managing cargo dependencies from the command line.";
+    homepage = "https://github.com/killercup/cargo-edit";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ humancalico ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6df1b6a4744a..6fb3c4326320 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10752,6 +10752,9 @@ in
   cargo-deny = callPackage ../development/tools/rust/cargo-deny {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+  cargo-edit = callPackage ../development/tools/rust/cargo-edit {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
   cargo-embed = callPackage ../development/tools/rust/cargo-embed { };
   cargo-expand = callPackage ../development/tools/rust/cargo-expand { };
   cargo-flash = callPackage ../development/tools/rust/cargo-flash { };

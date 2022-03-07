From: "Fintan Halpenny" <fintan.halpenny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-nextest: init at 0.9.9
Date: Mon, 07 Mar 2022 10:01:05 +0000
Message-ID: <163126.patch.ee0a3c0f32bf@nixpkgs.nixlore.dev>
In-Reply-To: <163126@nixpkgs.nixlore.dev>
References: <163126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163126/commits/ee0a3c0f32bf8bc5e63addd9ee970a5aaaf6dae8
X-GitHub-Login: FintanH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introducing the cargo-nextest[0][1] package into the Rust development
tooling section of packages.

[0]: https://nexte.st/
[1]: https://github.com/nextest-rs/nextest

Signed-off-by: Fintan Halpenny <fintan.halpenny@gmail.com>
---
 .../tools/rust/cargo-nextest/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-nextest/default.nix

diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
new file mode 100644
index 000000000000..dc7fe40352c7
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-nextest/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, openssl
+, pkg-config
+, Security
+, libiconv
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-nextest";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "nextest-rs";
+    repo = "nextest";
+    rev = "cargo-nextest-${version}";
+    sha256 = "sha256-1s1N126S51kg7aOgAb8oMts1zJcO6QRn1fwbQf6ZaJ8=";
+  };
+
+  cargoSha256 = "sha256-JxZyl5Hti3Hh33e7H/pXhM6WkU0kDDml0naBPYzvNy4=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    libiconv
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+  ];
+
+  meta = with lib; {
+    description = "Test runner for Rust";
+    homepage = "https://nexte.st";
+    license = with licenses; [ mit /* or */ asl20 ];
+    maintainers = with maintainers; [ fintohaps ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41abc3872bac..300b64ff5d35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13212,6 +13212,9 @@ with pkgs;
   cargo-outdated = callPackage ../tools/package-management/cargo-outdated {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
+  cargo-nextest = callPackage ../development/tools/rust/cargo-nextest {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
   cargo-release = callPackage ../tools/package-management/cargo-release {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

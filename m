From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-llvm-cov: init at 0.3.0
Date: Fri, 29 Apr 2022 20:05:39 +0000
Message-ID: <170938.patch.5d47c1b7da02@nixpkgs.nixlore.dev>
In-Reply-To: <170938@nixpkgs.nixlore.dev>
References: <170938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170938/commits/5d47c1b7da02fd0f4210c9dd6f5859544c72aa9b
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-llvm-cov/default.nix     | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-llvm-cov/default.nix

diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
new file mode 100644
index 000000000000..524f522dc2dd
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, libllvm }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-llvm-cov";
+  version = "0.3.0";
+
+  doCheck = false;
+
+  buildInputs = [ libllvm ];
+
+  src = builtins.fetchTarball {
+    url = "https://crates.io/api/v1/crates/${pname}/${version}/download";
+    sha256 = "sha256:0iswa2cdaf2123vfc42yj9l8jx53k5jm2y51d4xqc1672hi4620l";
+  };
+
+  cargoSha256 = "sha256-RzIkW/eytU8ZdZ18x0sGriJ2xvjVW+8hB85In12dXMg=";
+  meta = with lib; {
+    description = "Cargo llvm cov generates code coverage via llvm.";
+    homepage = "https://github.com/taiki-e/cargo-llvm-cov";
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ DieracDelta ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b091de97eaf..6dddb3ebd23a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13603,6 +13603,7 @@ with pkgs;
   cargo-graph = callPackage ../tools/package-management/cargo-graph { };
   cargo-license = callPackage ../tools/package-management/cargo-license { };
   cargo-llvm-lines = callPackage ../development/tools/rust/cargo-llvm-lines { };
+  cargo-llvm-cov = callPackage ../development/tools/rust/cargo-llvm-cov { };
   cargo-outdated = callPackage ../tools/package-management/cargo-outdated {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };

From: "Chad Jablonski" <chad@jablonski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-workspaces: init at 0.2.34
Date: Sun, 17 Jul 2022 03:10:37 +0000
Message-ID: <181792.patch.78f4f959281f@nixpkgs.nixlore.dev>
In-Reply-To: <181792@nixpkgs.nixlore.dev>
References: <181792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181792/commits/78f4f959281fd614a0f11f4f7d1ee5cb2c7dab72
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-workspaces/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-workspaces/default.nix

diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
new file mode 100644
index 000000000000..388b8a6c6d11
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-workspaces/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, openssl
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-workspaces";
+  version = "0.2.34";
+
+  src = fetchFromGitHub {
+    owner = "pksunkara";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-7oJ/jjrv2XbOyLKUqp7EMFGR+czNSXCpWI8/JX5kmH8=";
+  };
+
+  cargoSha256 = "sha256-vZyodSxQd89dyaw4lr8vsbNjztXhFVgD0FcBP8KdPss=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  sourceRoot = "source";
+  cargoRoot = pname;
+  buildAndTestSubdir = pname;
+
+  meta = with lib; {
+    description = "A tool for managing cargo workspaces and their crates";
+    homepage = "https://github.com/pksunkara/cargo-workspaces";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ cjab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ecf47d04846..664fd84354c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14306,6 +14306,7 @@ with pkgs;
   cargo-whatfeatures = callPackage ../development/tools/rust/cargo-whatfeatures {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+  cargo-workspaces = callPackage ../development/tools/rust/cargo-workspaces {};
 
   cargo-public-api = callPackage ../development/tools/rust/cargo-public-api { };
 
